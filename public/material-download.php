<?php
require dirname(__DIR__).'/bootstrap/app.php';
require_once dirname(__DIR__).'/functions/progress77.php';
require_once dirname(__DIR__).'/functions/materials-d4.php';
$u=current_user();
if(!$u || !rb71_role((int)$u['id'],'student')){http_response_code(403);exit;}
$uid=(int)$u['id'];
if (!allowed($uid, 'student.learn')) { http_response_code(403); exit('Learning access denied'); }

try {
 if($_SERVER['REQUEST_METHOD']!=='POST'){http_response_code(405);exit;}
 post_guard(); limit('material_download',(string)$uid,20,60);
 $cid=(int)field('course');$pid=(int)field('part');$id=(int)field('material');$preview=field('mode')==='preview';
 if(!rb77b_access($uid,$cid)){http_response_code(403);exit;}
 $part=null;foreach(rb77b_parts($uid,$cid) as $p)if((int)$p['id']===$pid){$part=$p;break;}
 if(!$part){http_response_code(403);exit;}
 $m=one("SELECT * FROM learning_materials WHERE id=? AND lecture_id=? AND status='active'",[$id,$part['lecture_id']]);
 if(!$m || !($preview?$m['allow_preview']:$m['allow_download'])){http_response_code(403);exit;}
 $tag=bin2hex(random_bytes(12));$stamp='My Rubani | Student #'.$uid.' | '.gmdate('Y-m-d').' | '.$tag;
 $mime='application/pdf';$ext='pdf';
 if($m['kind']==='note'){
  if(!class_exists('FPDF'))throw new RuntimeException('PDF library missing');
  $pdf=new FPDF();$pdf->SetAutoPageBreak(true,25);$pdf->AddPage();$pdf->SetFont('Arial','B',14);$pdf->MultiCell(0,8,rbd4_latin($m['title']));$pdf->SetFont('Arial','',11);$pdf->MultiCell(0,6,rbd4_latin($m['body']??''));$raw=$pdf->Output('S');
  $out=rbd4_pdf($raw,$stamp);
 }else{
  if(!rbd4_supported($m)){http_response_code(415);exit('Watermarked delivery is not available for this format.');}
  if(!preg_match('/^[a-f0-9]{64}$/D',$m['object_key']??''))throw new RuntimeException('Invalid storage key');
  $path=dirname(__DIR__).'/storage/learning-materials/'.$m['object_key'];if(!is_file($path)||is_link($path))throw new RuntimeException('Material unavailable');
  if($m['mime']==='application/pdf'){$out=rbd4_pdf(file_get_contents($path),$stamp);}
  else{
   if(!extension_loaded('gd'))throw new RuntimeException('GD missing');
   $size=getimagesize($path);if(!$size||$size[0]*$size[1]>12000000)throw new RuntimeException('Image exceeds processing limit');
   $im=$m['mime']==='image/png'?imagecreatefrompng($path):imagecreatefromjpeg($path);if(!$im)throw new RuntimeException('Image decode failed');
   $w=imagesx($im);$h=imagesy($im);if($w<300||$h<100)throw new RuntimeException('Image too small for watermark');
   imagealphablending($im,true);$color=imagecolorallocatealpha($im,90,35,130,35);$white=imagecolorallocatealpha($im,255,255,255,20);
   $lines=str_split($stamp,max(10,(int)floor(($w-20)/9)));if($h<count($lines)*18+20)throw new RuntimeException("Image too small for watermark");for($y=10;$y<$h-count($lines)*18;$y+=max(80,count($lines)*18+20)){foreach($lines as $i=>$line){imagestring($im,5,10,$y+$i*18+1,$line,$white);imagestring($im,5,9,$y+$i*18,$line,$color);}}
   ob_start();imagepng($im);$out=ob_get_clean();imagedestroy($im);$mime='image/png';$ext='png';
  }
 }
 if(!$out)throw new RuntimeException('Watermark generation failed');
 run('INSERT INTO learning_download_logs(material_id,user_id,download_key,mode) VALUES(?,?,?,?)',[$id,$uid,$tag,$preview?'preview':'download']);
 header('Cache-Control: private, no-store');header('Content-Type: '.$mime);header('Content-Disposition: '.($preview?'inline':'attachment').'; filename="my-rubani-material-'.$id.'.'.$ext.'"');echo $out;
}catch(Throwable $e){error_log('Material delivery: '.$e->getMessage());http_response_code(503);echo 'Protected material unavailable. Please contact support.';}
function rbd4_latin(string $s): string {if(preg_match('/[^\x09\x0A\x0D\x20-\x7E]/',$s))throw new RuntimeException('Unicode note PDF not supported yet');return $s;}
function rbd4_pdf(string $raw,string $stamp): string {
 if(!class_exists('setasign\\Fpdi\\Fpdi'))throw new RuntimeException('FPDI missing');
 $pdf=new \setasign\Fpdi\Fpdi();$pdf->SetAutoPageBreak(false);$n=$pdf->setSourceFile(\setasign\Fpdi\PdfParser\StreamReader::createByString($raw));if($n<1||$n>300)throw new RuntimeException('PDF page limit');
 for($i=1;$i<=$n;$i++){$t=$pdf->importPage($i);$s=$pdf->getTemplateSize($t);$pdf->AddPage($s['orientation'],[$s['width'],$s['height']]);$pdf->useTemplate($t);$pdf->SetFont('Arial','B',9);$pdf->SetTextColor(125,75,155);foreach([0.25,0.5,0.75] as $y){$pdf->SetXY(3,$s['height']*$y);$pdf->MultiCell(max(1,$s['width']-6),5,$stamp,0,'C');}}
 return $pdf->Output('S');
}
