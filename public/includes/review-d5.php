<?php
require_once dirname(__DIR__,2).'/functions/reviews-d5.php';
$minimum=rbd5_threshold($cid); $percent=rb77b_percent($parts); $review=rbd5_review($uid,$cid);
$rating=max(1,min(5,(int)($review['rating']??5)));
$eligible=$parts && $percent >= $minimum;
$labels=[1=>'Poor','Fair','Good','Very Good','Excellent'];
?>
<div data-pane="reviews" hidden>
<section class="rbD6-card" data-review-min="<?=$minimum?>" data-review-existing="<?=$review?1:0?>" data-review-user="<?=(int)$uid?>">
<header class="rbD6-head">
<svg class="rbD6-cap" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m2 9 10-5 10 5-10 5-10-5zm4 2v6c4 4 8 4 12 0v-6m4-2v7"/></svg>
<h3>How was your learning experience?</h3>
<p class="rbD6-unlock" role="status"><?=$eligible?'Review unlocked':'Review unlocks at '.$minimum.'% completion'?></p>
<p class="rbD6-course"><?=h($c['title'])?></p>
</header>
<p class="rbD6-locked" <?=$eligible?'hidden':''?>>Keep learning to unlock your review. Current progress: <span><?=$percent?></span>%.</p>
<form class="rbD6-form" method="post" action="/course-review.php" <?=$eligible?'':'hidden'?>>
<input type="hidden" name="csrf" value="<?=h(csrf())?>"><input type="hidden" name="course" value="<?=(int)$cid?>"><input type="hidden" name="part" value="<?=(int)$p['id']?>">
<fieldset class="rbD6-rating"><legend class="rbD6-sr">Rate this course</legend><div class="rbD6-stars">
<?php for($s=1;$s<=5;$s++):?><label class="rbD6-star"><input type="radio" name="rating" value="<?=$s?>" <?=$s===$rating?'checked':''?> required aria-label="<?=$s?> out of 5 stars"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2 15.1 8.4 22 9.4 17 14.3 18.2 21.2 12 18 5.8 21.2 7 14.3 2 9.4 8.9 8.4Z"/></svg></label><?php endfor;?>
</div><output class="rbD6-label" aria-live="polite"><?=h($labels[$rating])?></output></fieldset>
<label class="rbD6-feedback"><span class="rbD6-sr">Your experience</span><textarea name="body" maxlength="2000" rows="4" placeholder="Share your experience with this course..."><?=h($review['body']??'')?></textarea></label>
<button class="rbD6-submit" type="submit"><?=$review?'Update Review':'Submit Review'?></button>
</form>
<?php if($review):?><p class="rbD6-status" data-status="<?=h($review['status'])?>">Review status: <?=h(ucfirst($review['status']))?></p><?php endif;?>
</section>
</div>
<dialog class="rbD6-dialog" aria-labelledby="rbD6-dialog-title"><div class="rbD6-prompt"><span aria-hidden="true" class="rbD6-prompt-star">★</span><h3 id="rbD6-dialog-title">Your opinion matters!</h3><p>You have unlocked course reviews. Share your learning experience.</p><button type="button" data-review-now>Rate Now</button><button type="button" data-review-later>Later</button></div></dialog>
