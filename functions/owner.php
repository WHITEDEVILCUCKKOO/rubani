<?php
// Owner-only authorization. Never use a delegable permission for this boundary.
function rb3_owner(): array {
    $u=current_user();
    if (!$u || !has_role((int)$u['id'],'owner') || (empty($_SESSION['mfa']) && !(local_password_only() && !empty($_SESSION['local_password_only'])))) {http_response_code(403); exit('Owner sign-in with email verification required.');}
    return $u;
}
function rb3_rows(string $sql,array $args=[]): array {return run($sql,$args)->get_result()->fetch_all(MYSQLI_ASSOC);}
function rb3_id(string $key): int { $v=filter_var(field($key),FILTER_VALIDATE_INT,['options'=>['min_range'=>1]]); if(!$v) throw new DomainException('Invalid ID.'); return $v; }
function rb3_log(int $actor,string $event,int $target,string $type): void {run('INSERT INTO activity_logs(actor_id,event,target_type,target_id,ip,details) VALUES(?,?,?,?,?,?)',[$actor,$event,$type,$target,ip(),rb_log_details()]);}
function rb3_target(int $id): array {
    $u=one('SELECT id,status FROM users WHERE id=? FOR UPDATE',[$id]);
    if(!$u || has_role($id,'owner') || one("SELECT id FROM crm_recycle_bin WHERE module_name IN ('users','users_retired') AND record_id=?",[$id])) throw new DomainException('Owner accounts are protected.'); return $u;
}
function rb3_revoke(int $id): void {run('UPDATE users SET auth_version=auth_version+1 WHERE id=?',[$id]);run('UPDATE user_sessions SET revoked_at=UTC_TIMESTAMP() WHERE user_id=? AND revoked_at IS NULL',[$id]);}
function rb3_action(int $actor): void {
    post_guard(); db()->begin_transaction();
    try {
        $action=field('action'); $type='user';
        switch($action){
        case 'theme':
            $id=$actor; $theme=field('theme');
            if(!in_array($theme,['day','night'],true)) throw new DomainException('Invalid theme.');
            run('UPDATE user_profiles SET theme=? WHERE user_id=?',[$theme,$actor]);break;
        case 'create_account':
            if(!local_password_only()) throw new DomainException('Account creation here is local-only until email verification is implemented.');
            $username=trim(field('username'));$email=strtolower(trim(field('email')));$name=trim(field('full_name'));$role=field('role_code');
            if(!preg_match('/^[a-zA-Z0-9_]{3,40}$/D',$username)||!filter_var($email,FILTER_VALIDATE_EMAIL)||strlen($email)>191||$name===''||strlen($name)>191||!in_array($role,['admin','staff'],true)) throw new DomainException('Invalid account details.');
            $r=one('SELECT id FROM roles WHERE code=?',[$role]);if(!$r) throw new DomainException('Role missing.');
            run("INSERT INTO users(username,email,password_hash,status) VALUES(?,?,?,'active')",[$username,$email,password_new(field('password'))]);$id=(int)db()->insert_id;
            run('INSERT INTO user_profiles(user_id,full_name) VALUES(?,?)',[$id,$name]);run('INSERT INTO user_roles(user_id,role_id,assigned_by) VALUES(?,?,?)',[$id,$r['id'],$actor]);break;
        case 'recycle_account':
            $id=rb3_id('user');$u=rb3_target($id);
            if(field('confirmation')!=='DELETE') throw new DomainException('Type DELETE to confirm.');
            run("INSERT INTO crm_recycle_bin(module_name,record_id,snapshot,deleted_by,expires_at) VALUES('users',?,?,?,DATE_ADD(UTC_TIMESTAMP(),INTERVAL 30 DAY))",[$id,json_encode(['status'=>$u['status']],JSON_THROW_ON_ERROR),$actor]);
            run("UPDATE users SET status='archived' WHERE id=?",[$id]);rb3_revoke($id);break;
        case 'restore_archive':
            $id=rb3_id('user');$u=rb3_target($id);if($u['status']!=='archived') throw new DomainException('Not archived.');
            run("UPDATE users SET status='blocked' WHERE id=?",[$id]);rb3_revoke($id);break;
        case 'archive':
            $id=rb3_id('user');rb3_target($id);run("UPDATE users SET status='archived' WHERE id=?",[$id]);rb3_revoke($id);break;
        case 'create_role':
            $code=trim(field('code')); $name=trim(field('name'));
            if(!preg_match('/^[a-z][a-z0-9_]{2,63}$/D',$code)||$name===''||strlen($name)>191) throw new DomainException('Invalid role details.');
            run('INSERT INTO roles(code,name) VALUES(?,?)',[$code,$name]);$id=(int)db()->insert_id;$type='role';break;
        case 'role_grants':
            $id=rb3_id('role');$type='role';$r=one('SELECT * FROM roles WHERE id=? FOR UPDATE',[$id]);
            if(!$r||$r['is_protected']||in_array($r['code'],['owner','student'],true)) throw new DomainException('Protected role.');
            if(field('rb79_complete')!=='1') throw new DomainException('Incomplete permission form. Reload and try again.');
            $ids=$_POST['permissions']??[];if(!is_array($ids)||count($ids)>500) throw new DomainException('Invalid permissions.');
            run("DELETE rp FROM role_permissions rp JOIN permissions p ON p.id=rp.permission_id WHERE rp.role_id=? AND p.code NOT LIKE 'owner.%'",[$id]);
            foreach(array_unique($ids) as $p){if(!is_string($p)||!ctype_digit($p)||!one("SELECT id FROM permissions WHERE id=? AND code NOT LIKE 'owner.%'",[$p])) throw new DomainException('Invalid permission.');run('INSERT INTO role_permissions(role_id,permission_id) VALUES(?,?)',[$id,$p]);}
            break;
        case 'assign_role': case 'remove_role':
            $id=rb3_id('user');rb3_target($id);if(!privileged($id)) throw new DomainException('Student role management is disabled.');$rid=rb3_id('role');$r=one('SELECT code FROM roles WHERE id=? FOR UPDATE',[$rid]);if(!$r||$r['code']==='owner') throw new DomainException('Owner role cannot be assigned or removed here.');
            if($action==='assign_role') run('INSERT INTO user_roles(user_id,role_id,assigned_by) VALUES(?,?,?) ON DUPLICATE KEY UPDATE assigned_by=VALUES(assigned_by)',[$id,$rid,$actor]);
            else run('DELETE FROM user_roles WHERE user_id=? AND role_id=?',[$id,$rid]);rb3_revoke($id);break;
        case 'override':
            $id=rb3_id('user');rb3_target($id);if(!privileged($id)) throw new DomainException('Student permission overrides are disabled.');$p=rb3_id('permission');$effect=field('effect');
            if(!one("SELECT id FROM permissions WHERE id=? AND code NOT LIKE 'owner.%'",[$p])||!in_array($effect,['allow','deny','inherit'],true)) throw new DomainException('Invalid override.');
            if($effect==='inherit') run('DELETE FROM user_permissions WHERE user_id=? AND permission_id=?',[$id,$p]);else run('INSERT INTO user_permissions(user_id,permission_id,effect) VALUES(?,?,?) ON DUPLICATE KEY UPDATE effect=VALUES(effect)',[$id,$p,$effect]);rb3_revoke($id);break;
        case 'block': case 'unblock': case 'revoke_sessions':
            $id=rb3_id('user');$u=rb3_target($id);
            if($action==='block'){if($u['status']!=='active') throw new DomainException('Only active accounts can be blocked.');run("UPDATE users SET status='blocked' WHERE id=?",[$id]);}
            if($action==='unblock'){if($u['status']!=='blocked') throw new DomainException('Only blocked accounts can be unblocked.');run("UPDATE users SET status='active' WHERE id=? AND (email_verified_at IS NOT NULL OR ?=1)",[$id,local_password_only()?1:0]);}
            rb3_revoke($id);break;
        default: throw new DomainException('Unknown action.');
        }
        rb3_log($actor,'owner_'.$action,$id,$type);db()->commit();
    } catch(Throwable $e){db()->rollback();throw $e;}
}
function rb3_hidden(string $action): void {echo '<input type="hidden" name="csrf" value="'.h(csrf()).'"><input type="hidden" name="action" value="'.h($action).'">';}
