<?php $tc=json_decode((string)($record['config']??'{}'),true); if(!is_array($tc))$tc=[]; $tt=$tc['testimonial_type']??'text'; ?>
<label>Testimonial type<select name="testimonial_type"><?php foreach(['text'=>'Text','youtube'=>'YouTube video','upload'=>'Uploaded MP4'] as $key=>$label): ?><option value="<?=h($key)?>" <?=$tt===$key?'selected':''?>><?=h($label)?></option><?php endforeach ?></select></label>
<label>Designation<input name="testimonial_designation" maxlength="191" value="<?=h($tc['testimonial_designation']??'')?>"></label>
<label>Course name<input name="testimonial_course" maxlength="191" value="<?=h($tc['testimonial_course']??'')?>"></label>
<label>Rating<select name="testimonial_rating"><?php for($i=0;$i<=5;$i++): ?><option value="<?=$i?>" <?=(int)($tc['testimonial_rating']??0)===$i?'selected':''?>><?=$i?:'Not rated'?></option><?php endfor ?></select></label>
<label>Show on homepage<select name="testimonial_home"><option value="1" <?=!empty($tc['testimonial_home'])?'selected':''?>>Yes</option><option value="0" <?=empty($tc['testimonial_home'])?'selected':''?>>No</option></select></label>
<label>YouTube link<input type="url" name="testimonial_youtube" value="<?=h(!empty($tc['testimonial_youtube_id'])?'https://www.youtube.com/watch?v='.$tc['testimonial_youtube_id']:'')?>"></label>
<label>Upload testimonial MP4 (max 100 MB)<input type="file" name="testimonial_video" accept="video/mp4"></label>
<?php if($tt==='upload'&&!empty($tc['testimonial_video_id'])): ?><label>Current video<video controls preload="metadata" width="240" src="/testimonial-video.php?id=<?=(int)$record['id']?>"></video></label><?php endif ?>
<?php if($tt==='youtube'&&!empty($tc['testimonial_youtube_id'])): ?><p><a href="https://www.youtube.com/watch?v=<?=h($tc['testimonial_youtube_id'])?>" target="_blank" rel="noopener noreferrer">Preview on YouTube</a></p><?php endif ?>
<p>Use Title for student/customer name, Body for their testimonial and the image field for their photo or video thumbnail. Select the corresponding media type before saving.</p>
