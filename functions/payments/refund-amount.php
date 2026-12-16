<?php
declare(strict_types=1);
function rb810c_minor(string $v): int {
 if(!preg_match('/^([0-9]{1,10})(?:\.([0-9]{1,2}))?$/D',$v,$m))throw new DomainException('Invalid INR amount.');
 $n=(int)$m[1]*100+(int)str_pad($m[2]??'',2,'0');
 if($n<1)throw new DomainException('Invalid INR amount.');return $n;
}
