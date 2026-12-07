// Decode locally into a canvas: no blob/data URL CSP exception needed.
(() => {
 const box=document.querySelector('[data-rb065-preview]'), input=document.querySelector('input[name="rb06_image"]');
 if(!box||!input)return;
 const canvas=box.querySelector('canvas'), note=box.querySelector('[data-rb065-note]'); let revision=0;
 input.addEventListener('change',async()=>{const token=++revision; canvas.hidden=true; const file=input.files[0]; note.textContent='Select a new image'; if(!file)return;
 if(!['image/jpeg','image/png','image/webp'].includes(file.type)||file.size>5*1024*1024){note.textContent='Choose JPG, PNG or WebP up to 5 MB.';input.value='';return;}
 try{const bitmap=await createImageBitmap(file);if(token!==revision){bitmap.close();return;}const scale=Math.min(480/bitmap.width,270/bitmap.height,1);canvas.width=Math.max(1,Math.round(bitmap.width*scale));canvas.height=Math.max(1,Math.round(bitmap.height*scale));canvas.getContext('2d').drawImage(bitmap,0,0,canvas.width,canvas.height);bitmap.close();canvas.hidden=false;note.textContent=file.name;}catch{if(token===revision){note.textContent='Cannot preview this image.';input.value='';}} });
})();
