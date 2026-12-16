<?php
require __DIR__.'/../functions/payments/refund-amount.php';
require __DIR__.'/../functions/payments/refund-review.php';
$n=0;foreach(['100'=>10000,'299.50'=>29950,'0.01'=>1,'1.2'=>120] as $v=>$expected){if(rb810c_minor((string)$v)!==$expected)exit(1);$n++;}
foreach(['0','-1','1.001','1e2','abc',''] as $v){try{rb810c_minor($v);exit(1);}catch(DomainException $e){$n++;}}
rb88_amount(39950,10000,29950);$n++;try{rb88_amount(39950,10000,29951);exit(1);}catch(DomainException $e){$n++;}echo "$n checks passed. No API or DB writes.\n";
