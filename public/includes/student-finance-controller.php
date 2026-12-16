<?php
if(!isset($uid)||!allowed($uid,'student.purchase')){http_response_code(403);exit;}
require_once dirname(__DIR__,2).'/functions/payments/refund-actions.php';
require_once dirname(__DIR__,2).'/functions/payments/report89c.php';
if(isset($_GET['receipt']))rb9c_receipt(rb9c_id($_GET['receipt']),$uid);
$review=env('APP_ENV')==='local'&&env('PAYMENT_MODE')==='test'&&env('PHONEPE_ENV')==='sandbox'&&env('REFUND_REVIEW_ENABLED','false')==='true';
if($_SERVER['REQUEST_METHOD']==='POST'){
 post_guard();
 if(field('action')==='finance_read'){
 $id=rb88c_id(field('id'));
 try { limit('student_refund_read',(string)$uid,60,60); run("INSERT INTO refund_student_reads(user_id,refund_id,seen_version) SELECT ?,r.id,r.updated_at FROM refunds r JOIN payments p ON p.id=r.payment_id JOIN orders o ON o.id=p.order_id WHERE r.id=? AND o.user_id=? AND r.status<>'requested' AND r.updated_at=? ON DUPLICATE KEY UPDATE seen_version=VALUES(seen_version)",[$uid,$id,$uid,field('version')]); } catch (mysqli_sql_exception $e) { if ((int)$e->getCode()!==1146) throw $e; $_SESSION['rb89_flash']='Refund notifications temporarily unavailable.'; } catch (DomainException $e) { $_SESSION['rb89_flash']='Please try again later.'; }
 header('Location: /student.php?finance=refunds#orders',true,303);exit;
 }
 try{limit('student_payment_action',(string)$uid,10,60);if(!$review)throw new DomainException('Requests disabled.');
 $id=rb88c_id(field('id'));
 if(field('action')==='refund'){
 $p=one("SELECT p.amount_minor FROM payments p JOIN orders o ON o.id=p.order_id WHERE p.id=? AND o.user_id=? AND EXISTS(SELECT 1 FROM order_items i WHERE i.order_id=o.id AND i.course_id IS NOT NULL)",[$id,$uid]);
 if(!$p)throw new DomainException('Payment unavailable.');
 rb88_request($uid,$id,0,field('reason'));
 }elseif(field('action')==='cancel'){rb88c_cancel($id);}else throw new DomainException('Invalid action.');
 $_SESSION['rb89_flash']='Request saved.';
 }catch(Throwable $e){$_SESSION['rb89_flash']='Request could not be saved. Check eligibility or contact support.';}
 header('Location: /student.php?finance=payments#orders',true,303);exit;
}
