<?php
// All material delivery is restricted to active student enrollments.
function rbd4_materials(int $lecture): array {
 return run("SELECT id,kind,title,body,original_name,mime,size_bytes,allow_download,allow_preview FROM learning_materials WHERE lecture_id=? AND status='active' ORDER BY sort_order,id",[$lecture])->get_result()->fetch_all(MYSQLI_ASSOC);
}
function rbd4_supported(array $m): bool {return in_array($m['mime'],['application/pdf','image/png','image/jpeg'],true);}
