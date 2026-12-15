<?php
require dirname(__DIR__).'/functions/payments/pricing.php';
foreach([[99900,49950,0,49950],[99900,49950,1800,58941],[1,0,5000,2],[99900,99900,1800,0]] as [$p,$d,$t,$expected]){if(rb82_amounts($p,$d,$t)['total']!==$expected){exit(1);}echo "PASS pricing $p/$d/$t\n";}
try{rb82_amounts(100,101,0);exit(1);}catch(DomainException $e){echo "PASS invalid discount rejected\n";}
