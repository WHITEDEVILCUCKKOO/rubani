<?php
declare(strict_types=1);
require_once __DIR__.'/billing.php';
require_once __DIR__.'/pricing.php';
require_once __DIR__.'/gateway.php';
// Serialize checkout attempts by student and coupon. No gateway call here.
function rb83_order(int $uid,int $cid,array $billing,string $code,string $key,bool $save,array $expected): int {
 $config=rb81_config();
 if(env('APP_ENV')!=='local'||$config['mode']!=='test')throw new DomainException('Order testing is available locally only.');
 if($config['gateway']==='phonepe')rb81_gateway();
 if(!preg_match('/^[a-f0-9]{64}$/D',$key))throw new DomainException('Invalid checkout token.');
 $billing=rb83_billing($billing);$json=json_encode($billing,JSON_THROW_ON_ERROR|JSON_UNESCAPED_UNICODE);
 $d=db();$d->query('SET TRANSACTION ISOLATION LEVEL READ COMMITTED');$d->begin_transaction();
 try{
 if(!one("SELECT id FROM users WHERE id=? AND status='active' FOR UPDATE",[$uid]))throw new DomainException('Account unavailable.');
 $old=one('SELECT o.id FROM orders o JOIN order_items i ON i.order_id=o.id WHERE o.user_id=? AND i.course_id=? AND o.idempotency_key=?',[$uid,$cid,$key]);
 if(!$old)$old=one("SELECT o.id FROM orders o JOIN order_items i ON i.order_id=o.id WHERE o.user_id=? AND i.course_id=? AND (o.status NOT IN ('failed','cancelled','expired','refunded') OR EXISTS (SELECT 1 FROM payments p WHERE p.order_id=o.id AND (p.verified_at IS NULL OR p.status NOT IN ('failed','cancelled','expired','refunded','paid','success','successful','completed')))) ORDER BY o.id DESC LIMIT 1",[$uid,$cid]);
 if($old){$d->commit();return (int)$old['id'];}
 one('SELECT id FROM courses WHERE id=? FOR UPDATE',[$cid]);
 if($code!=='')one('SELECT id FROM coupons WHERE code=? FOR UPDATE',[$code]);
 $q=rb82_quote($uid,$cid,$code);
 foreach(['subtotal','discount','tax','total','coupon_id'] as $k)if(($q[$k]??null)!==($expected[$k]??null))throw new DomainException('Price changed. Refresh the quote and review again.');
 $no='RB-'.gmdate('Ymd').'-'.strtoupper(bin2hex(random_bytes(10)));
 run("INSERT INTO orders(user_id,order_no,currency,subtotal_minor,discount_minor,tax_minor,total_minor,status,idempotency_key) VALUES(?,?,'INR',?,?,?,?,'pending',?)",[$uid,$no,$q['subtotal'],$q['discount'],$q['tax'],$q['total'],$key]);$id=(int)$d->insert_id;
 run('INSERT INTO order_items(order_id,course_id,title_snapshot,price_minor,discount_minor,tax_minor,validity_days) VALUES(?,?,?,?,?,?,?)',[$id,$cid,$q['course']['title'],$q['subtotal'],$q['discount'],$q['tax'],$q['course']['validity_days']]);
 run('INSERT INTO payment_order_billing(order_id,billing_json,tax_bps) VALUES(?,?,?)',[$id,$json,$q['tax_bps']]);
 if($q['coupon_id']!==null)run("INSERT INTO coupon_usage(promotion_id,order_id,user_id,discount_minor,status) VALUES(?,?,?,?,'reserved')",[$q['coupon_id'],$id,$uid,$q['discount']]);
 if($save)run('INSERT INTO payment_saved_billing(user_id,billing_json) VALUES(?,?) ON DUPLICATE KEY UPDATE billing_json=VALUES(billing_json)',[$uid,$json]);
 $d->commit();return $id;
 }catch(Throwable $e){$d->rollback();throw $e;}
}
