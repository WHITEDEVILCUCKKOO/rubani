(()=>{
 const v=document.getElementById('rb77-video'),m=document.getElementById('rb77-message');if(!v)return;
 window.addEventListener('hashchange',()=>{if(location.hash!=='#learning')v.pause()});
 // Unique player per page; quality URLs inherit the same key.
 const key=Array.from(crypto.getRandomValues(new Uint8Array(32)),x=>x.toString(16).padStart(2,'0')).join('');
 const source=new URL(v.dataset.source,location.href);source.searchParams.set('player',key);v.dataset.source=source.href;
 const lease=async(action)=>{try{return await fetch(source.href,{method:'POST',body:new URLSearchParams({csrf:v.dataset.csrf,playback_action:action}),keepalive:true});}catch{return null;}};
 let heartbeatBusy=false;
 setInterval(async()=>{if(v.paused||heartbeatBusy)return;heartbeatBusy=true;try{const r=await lease('heartbeat');if(!r||!r.ok){v.pause();m.textContent='Playback unavailable: another player may be active. Reload to retry.';}}finally{heartbeatBusy=false;}},15000);
 window.addEventListener('pagehide',()=>{lease('release');});
 const d=v.dataset,next=document.getElementById('rb77-next'),replay=document.getElementById('rb77-replay');let queue=Promise.resolve(),ending=false;
 function save(playing=false){if(!Number.isFinite(v.duration))return queue;const position=String(Math.round(v.currentTime*1000));queue=queue.then(async()=>{try{const r=await fetch('/progress-save.php',{method:'POST',body:new URLSearchParams({csrf:d.csrf,course:d.course,part:d.part,position,playing:playing?'1':'0'}),keepalive:true});const j=await r.json();if(!r.ok)throw Error(j.error||'Save failed');document.getElementById('rb77-percent').textContent=j.percent+'%';m.textContent='Progress saved';return true;}catch(e){m.textContent='Progress not saved: '+e.message;return false;}});return queue;}
 const error=()=>{m.textContent='Playback unavailable.'};
 v.addEventListener('loadedmetadata',()=>{const t=Number(d.position)/1000;if(d.autoplay!=='1'&&t>0&&t<v.duration-2)v.currentTime=t;save();if(d.autoplay==='1')v.play().catch(()=>{m.textContent='Press Play to continue.'});},{once:true});
 if(v.canPlayType('application/vnd.apple.mpegurl'))v.src=d.source;else if(window.Hls&&Hls.isSupported()){const h=new Hls();window.rb77Hls=h;h.loadSource(d.source);h.attachMedia(v);h.on(Hls.Events.ERROR,(_,x)=>{if(x.fatal){error();if(x.response?.code===409)m.textContent='Another player is active. Close it and retry after 60 seconds.';h.destroy()}})}else{error();return;}
 v.addEventListener('error',error);v.addEventListener('play',()=>{ending=false;replay.hidden=true;save(false)});v.addEventListener('pause',()=>{if(!v.ended&&!v.seeking)save(true)});v.addEventListener('seeked',()=>save(false));
 v.addEventListener('ended',async()=>{if(ending)return;ending=true;const ok=await save(true);if(next&&ok){await lease('release');const url=new URL(next.href);url.searchParams.set('autoplay','1');location.assign(url.href);}else{replay.hidden=false;}});
 replay.addEventListener('click',()=>{v.currentTime=0;v.play().catch(()=>{});});setInterval(()=>{if(!v.paused&&!v.seeking)save(true)},5000);
})();

// E.3 native HLS quality selector: retain the working playback engine.
(async()=>{
 const v=document.getElementById('rb77-video'), q=document.getElementById('rb77-quality');
 if(!v||!q||window.rb77Hls||!v.canPlayType('application/vnd.apple.mpegurl'))return;
 const source=new URL(v.dataset.source,location.href);
 if(source.origin!==location.origin)return;
 try{
  const response=await fetch(source,{credentials:'same-origin',cache:'no-store'});
  if(!response.ok)return;
  const lines=(await response.text()).split(/\r?\n/), levels=new Map();
  for(let i=0;i<lines.length-1;i++){
   if(!lines[i].startsWith('#EXT-X-STREAM-INF:'))continue;
   const height=lines[i].match(/RESOLUTION=\d+x(\d+)/)?.[1];
   const url=new URL(lines[i+1].trim(),source);
   if(height&&url.origin===source.origin&&url.pathname===source.pathname&&url.searchParams.get('video')===source.searchParams.get('video'))levels.set(height,url.href);
  }
  if(!levels.size)return;
  q.replaceChildren(new Option('Auto','auto'),...Array.from(levels.keys()).sort((a,b)=>Number(a)-Number(b)).map(h=>new Option(h+'p',h)));
  let selected='auto';
  q.onchange=()=>{
   const choice=q.value, target=choice==='auto'?source.href:levels.get(choice);
   if(!target||choice===selected)return;
   const time=v.currentTime, paused=v.paused, rate=v.playbackRate, volume=v.volume, muted=v.muted;
   const previous=selected; q.disabled=true;
   let timer;
   function cleanup(){clearTimeout(timer);v.removeEventListener('loadedmetadata',ready);v.removeEventListener('error',failed);q.disabled=false;}
   function ready(){cleanup();selected=choice;v.playbackRate=rate;v.volume=volume;v.muted=muted;if(Number.isFinite(v.duration))v.currentTime=Math.min(time,v.duration);if(!paused)v.play().catch(()=>{});}
   function failed(){cleanup();q.value=previous;v.addEventListener('loadedmetadata',()=>{v.playbackRate=rate;v.volume=volume;v.muted=muted;if(Number.isFinite(v.duration))v.currentTime=Math.min(time,v.duration);if(!paused)v.play().catch(()=>{});},{once:true});v.src=previous==='auto'?source.href:levels.get(previous);v.load();}
   v.addEventListener('loadedmetadata',ready);v.addEventListener('error',failed);timer=setTimeout(failed,15000);v.src=target;v.load();
  };
 }catch(e){console.warn('Quality list unavailable',e);}
})();
