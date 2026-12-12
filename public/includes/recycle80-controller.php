<?php
if(!privileged($rb80Actor)||!allowed($rb80Actor,'recycle_bin.view')){http_response_code(403);exit;}
$rb80Url=$rb80Owner?'owner.php?tab=recycle':'crm.php?module=recycle_bin';
$rb80Scope=$rb80Owner?"module_name NOT IN ('users_retired','videos_retired')":"module_name NOT IN ('users','users_retired','videos_retired')";
$rb80Error='';$rb80Flash=$_SESSION['rb80_flash']??'';unset($_SESSION['rb80_flash']);
if($_SERVER['REQUEST_METHOD']==='POST'){
 try{post_guard();$rid=(int)field('id');if(!one("SELECT id FROM crm_recycle_bin WHERE id=? AND $rb80Scope",[$rid]))throw new DomainException('Record unavailable');rb75_action($rb80Actor,$rid,field('action'));$_SESSION['rb80_flash']='Action completed successfully.';header('Location: '.$rb80Url);exit;}
 catch(DomainException $e){$rb80Error=$e->getMessage();}catch(Throwable $e){error_log($e->getMessage());$rb80Error='Action failed. Check linked records or PHP log.';}
}
$rb80Q=is_string($_GET['q']??null)?substr(trim($_GET['q']),0,100):'';
$rb80Where="$rb80Scope AND (module_name LIKE ? OR CAST(record_id AS CHAR) LIKE ?)";
$rb80Args=['%'.$rb80Q.'%','%'.$rb80Q.'%'];
$rb80Total=(int)one("SELECT COUNT(*) n FROM crm_recycle_bin WHERE $rb80Where",$rb80Args)['n'];
$rb80Pages=max(1,(int)ceil($rb80Total/20));$rb80Page=max(1,min($rb80Pages,(int)($_GET['page']??1)));
$rb80Rows=run("SELECT id,module_name,record_id,deleted_by,deleted_at,expires_at FROM crm_recycle_bin WHERE $rb80Where ORDER BY id DESC LIMIT 20 OFFSET ?",[...$rb80Args,($rb80Page-1)*20])->get_result();
