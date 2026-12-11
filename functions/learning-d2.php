<?php
// Private material storage. No public URL or student delivery in this stage.
function rbd2_upload(): ?array {
    $f=$_FILES['material']??null;
    if (!$f || $f['error']===UPLOAD_ERR_NO_FILE) return null;
    if ($f['error']!==UPLOAD_ERR_OK || !is_uploaded_file($f['tmp_name'])) throw new DomainException('Upload failed. Check PHP upload limits.');
    if ($f['size']<1 || $f['size']>20*1024*1024) throw new DomainException('Maximum file size is 20 MB.');
    $name=basename(str_replace('\\','/',$f['name']));
    $ext=strtolower(pathinfo($name,PATHINFO_EXTENSION));
    $mime=(new finfo(FILEINFO_MIME_TYPE))->file($f['tmp_name']);
    $types=['pdf'=>['application/pdf'],'png'=>['image/png'],'jpg'=>['image/jpeg'],'jpeg'=>['image/jpeg'],'zip'=>['application/zip','application/x-zip-compressed'],'docx'=>['application/zip','application/vnd.openxmlformats-officedocument.wordprocessingml.document'],'pptx'=>['application/zip','application/vnd.openxmlformats-officedocument.presentationml.presentation'],'xlsx'=>['application/zip','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet']];
    if (!isset($types[$ext]) || !in_array($mime,$types[$ext],true)) throw new DomainException('Unsupported file type.');
    if (in_array($ext,['docx','pptx','xlsx'],true)) {
        if (!class_exists('ZipArchive')) throw new DomainException('Enable PHP zip extension for Office documents.');
        $z=new ZipArchive(); if($z->open($f['tmp_name'])!==true) throw new DomainException('Invalid Office file.');
        $entry=['docx'=>'word/document.xml','pptx'=>'ppt/presentation.xml','xlsx'=>'xl/workbook.xml'][$ext];
        $ok=$z->locateName('[Content_Types].xml')!==false && $z->locateName($entry)!==false; $z->close();
        if(!$ok) throw new DomainException('Invalid Office file.');
    }
    $dir=dirname(__DIR__).'/storage/learning-materials';
    if(!is_dir($dir)&&!mkdir($dir,0700,true)&&!is_dir($dir)) throw new RuntimeException('Storage unavailable');
    $key=bin2hex(random_bytes(32));
    if(!move_uploaded_file($f['tmp_name'],$dir.'/'.$key)) throw new RuntimeException('Storage write failed');
    return [$key,mb_substr($name,0,191),$mime,(int)$f['size']];
}
function rbd2_remove_file(?string $key): void {if($key && preg_match('/^[a-f0-9]{64}$/D',$key)){ $p=dirname(__DIR__).'/storage/learning-materials/'.$key; if(is_file($p)&&!unlink($p)) error_log('Learning material cleanup failed'); }}
