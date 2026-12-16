<?php
// Preserve old bookmarks and receipt links; dashboard performs authorization.
if($_SERVER['REQUEST_METHOD']!=='GET'){http_response_code(405);exit;}
$q=['finance'=>($_GET['view']??'')==='refunds'?'refunds':'payments'];foreach(['receipt','page','status'] as $k)if(is_string($_GET[$k]??null))$q[$k]=$_GET[$k];header('Location: /student.php?'.http_build_query($q).'#orders',true,303);exit;
