<?php
declare(strict_types=1);
// Quotes only: no order creation, reservation or payment in Part 08.2.
function rb82_amounts(int $price,int $discount,int $bps): array {
    if($price<0 || $price>100000000000 || $discount<0 || $discount>$price || $bps<0 || $bps>10000) throw new DomainException('Invalid pricing configuration.');
    $net=$price-$discount; $tax=intdiv($net*$bps+5000,10000);
    return ['subtotal'=>$price,'discount'=>$discount,'tax'=>$tax,'total'=>$net+$tax];
}
function rb82_quote(int $uid,int $cid,string $code=''): array {
    $c=one("SELECT c.* FROM courses c JOIN categories ca ON ca.id=c.category_id LEFT JOIN subcategories sc ON sc.id=c.subcategory_id WHERE c.id=? AND c.status='published' AND ca.active=1 AND (c.subcategory_id IS NULL OR (sc.active=1 AND sc.category_id=c.category_id)) AND c.currency='INR'",[$cid]);
    if(!$c) throw new DomainException('Course unavailable.');
    if(one('SELECT id FROM enrollments WHERE user_id=? AND course_id=? AND revoked_at IS NULL AND starts_at<=UTC_TIMESTAMP() AND (ends_at IS NULL OR ends_at>UTC_TIMESTAMP())',[$uid,$cid])) throw new DomainException('You already have access to this course.');
    $price=(int)$c['price_minor']; rb82_amounts($price,0,0); $discount=0; $coupon=null;
    if($code!==''){
        if(strlen($code)>64) throw new DomainException('Invalid promo code.');
        $coupon=one("SELECT * FROM coupons WHERE code=? AND active=1 AND currency='INR' AND (starts_at IS NULL OR starts_at<=UTC_TIMESTAMP()) AND (ends_at IS NULL OR ends_at>UTC_TIMESTAMP())",[$code]);
        if(!$coupon || $price<(int)$coupon['minimum_minor']) throw new DomainException('Promo code unavailable or minimum amount not met.');
        $id=(int)$coupon['id'];
        if(one('SELECT id FROM coupon_targets WHERE promotion_id=? LIMIT 1',[$id]) && !one('SELECT id FROM coupon_targets WHERE promotion_id=? AND plan_id IS NULL AND (course_id IS NULL OR course_id=?) AND (category_id IS NULL OR category_id=?) AND (course_id IS NOT NULL OR category_id IS NOT NULL) LIMIT 1',[$id,$cid,$c['category_id']])) throw new DomainException('Promo code does not apply to this course.');
        // Conservatively count every usage except explicitly released/cancelled/failed.
        $counts=one("SELECT COUNT(*) AS total, COALESCE(SUM(user_id=?),0) AS personal FROM coupon_usage WHERE promotion_id=? AND status NOT IN ('released','cancelled','failed','expired')",[$uid,$id]);
        if(($coupon['usage_limit']!==null && (int)$counts['total'] >= (int)$coupon['usage_limit']) || ($coupon['per_user_limit']!==null && (int)$counts['personal'] >= (int)$coupon['per_user_limit'])) throw new DomainException('Promo code usage limit reached.');
        $v=(int)$coupon['discount_value'];
        $discount=$coupon['discount_type']==='percent'?intdiv($price*min(10000,$v)+5000,10000):min($price,$v);
        if($coupon['maximum_minor']!==null) $discount=min($discount,(int)$coupon['maximum_minor']);
    }
    $raw=env('PAYMENT_TAX_BPS','0'); if(!ctype_digit($raw)||strlen($raw)>5) throw new DomainException('Invalid tax configuration.');
    return rb82_amounts($price,$discount,(int)$raw)+['course'=>$c,'coupon_id'=>$coupon['id']??null,'code'=>$coupon['code']??'','tax_bps'=>(int)$raw];
}
function rb82_money(int $minor): string {return '₹'.number_format($minor/100,2);}
