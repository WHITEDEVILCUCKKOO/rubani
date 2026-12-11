<?php
// Legacy links continue to work through the CRM authorization checks.
$module=($_GET['kind']??'')==='note'?'instructor_notes':'learning_resources';
$q=['module'=>$module]; foreach(['id','page','saved'] as $key) if(isset($_GET[$key]) && is_scalar($_GET[$key])) $q[$key]=(int)$_GET[$key];
header('Location: /crm.php?'.http_build_query($q),true,303); exit;
