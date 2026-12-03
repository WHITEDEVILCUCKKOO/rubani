<?php
// CLI-only provisioning. Password is read from STDIN, never command arguments.
if(PHP_SAPI!=='cli') exit(1);
require dirname(__DIR__).'/bootstrap/app.php';
if(one("SELECT ur.id FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE r.code='owner'")) exit("Owner already exists.\n");
echo 'Username: '; $username=trim(fgets(STDIN)); echo 'Verified owner email: '; $email=strtolower(trim(fgets(STDIN))); echo 'Password (terminal may echo; use private terminal): '; $password=rtrim(fgets(STDIN),"\r\n");
if(!preg_match('/^[a-zA-Z0-9_]{3,40}$/D',$username)||!filter_var($email,FILTER_VALIDATE_EMAIL)||strlen($email)>191) exit("Invalid input\n");
$hash=password_new($password); db()->begin_transaction(); try {one("SELECT id FROM roles WHERE code='owner' FOR UPDATE"); if(one("SELECT ur.id FROM user_roles ur JOIN roles r ON r.id=ur.role_id WHERE r.code='owner'")) throw new RuntimeException('Owner exists'); run("INSERT INTO users(username,email,password_hash,status,email_verified_at) VALUES(?,?,?,'active',UTC_TIMESTAMP())",[$username,$email,$hash]); $id=db()->insert_id; run('INSERT INTO user_profiles(user_id,full_name) VALUES(?,?)',[$id,'System Owner']); run("INSERT INTO user_roles(user_id,role_id) SELECT ?,id FROM roles WHERE code='owner'",[$id]); db()->commit(); echo "Owner created. Email OTP required at login.\n";}catch(Throwable $e){db()->rollback();exit("Owner creation failed.\n");}
