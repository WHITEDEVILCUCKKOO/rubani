(()=>{
 const v=document.getElementById('rb77-video'),m=document.getElementById('rb77-message');if(!v)return;
 window.addEventListener('hashchange',()=>{if(location.hash!=='#learning')v.pause()});
 const d=v.dataset,next=document.getElementById('rb77-next'),replay=document.getElementById('rb77-replay');let queue=Promise.resolve(),ending=false;
 function save(playing=false){if(!Number.isFinite(v.duration))return queue;const position=String(Math.round(v.currentTime*1000));queue=queue.then(async()=>{try{const r=await fetch('/progress-save.php',{method:'POST',body:new URLSearchParams({csrf:d.csrf,course:d.course,part:d.part,position,playing:playing?'1':'0'}),keepalive:true});const j=await r.json();if(!r.ok)throw Error(j.error||'Save failed');document.getElementById('rb77-percent').textContent=j.percent+'%';m.textContent='Progress saved';return true;}catch(e){m.textContent='Progress not saved: '+e.message;return false;}});return queue;}
 const error=()=>{m.textContent='Playback unavailable.'};
 v.addEventListener('loadedmetadata',()=>{const t=Number(d.position)/1000;if(d.autoplay!=='1'&&t>0&&t<v.duration-2)v.currentTime=t;save();if(d.autoplay==='1')v.play().catch(()=>{m.textContent='Press Play to continue.'});},{once:true});
 if(v.canPlayType('application/vnd.apple.mpegurl'))v.src=d.source;else if(window.Hls&&Hls.isSupported()){const h=new Hls();window.rb77Hls=h;h.loadSource(d.source);h.attachMedia(v);h.on(Hls.Events.ERROR,(_,x)=>{if(x.fatal){error();h.destroy()}})}else{error();return;}
 v.addEventListener('error',error);v.addEventListener('play',()=>{ending=false;replay.hidden=true;save(false)});v.addEventListener('pause',()=>{if(!v.ended&&!v.seeking)save(true)});v.addEventListener('seeked',()=>save(false));
 v.addEventListener('ended',async()=>{if(ending)return;ending=true;const ok=await save(true);if(next&&ok){const url=new URL(next.href);url.searchParams.set('autoplay','1');location.assign(url.href);}else{replay.hidden=false;}});
 replay.addEventListener('click',()=>{v.currentTime=0;v.play().catch(()=>{});});setInterval(()=>{if(!v.paused&&!v.seeking)save(true)},5000);
})();
