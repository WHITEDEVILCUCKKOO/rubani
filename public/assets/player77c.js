(()=>{
 const $=id=>document.getElementById('rb77-'+id),v=$('video'),stage=$('stage');if(!v)return;
 const play=()=>v.paused?v.play().catch(()=>{}):v.pause();
 $('play').onclick=$('big').onclick=play;v.onclick=play;
 const seek=n=>{if(Number.isFinite(v.duration))v.currentTime=Math.max(0,Math.min(v.duration,v.currentTime+n))};
 $('back').onclick=()=>seek(-10);$('forward').onclick=()=>seek(10);$('mute').onclick=()=>v.muted=!v.muted;
 $('volume').oninput=e=>{v.volume=Number(e.target.value);v.muted=false};$('speed').onchange=e=>v.playbackRate=Number(e.target.value);
 $('seek').oninput=e=>{if(Number.isFinite(v.duration))v.currentTime=v.duration*Number(e.target.value)/1000};
 const fmt=t=>Number.isFinite(t)?Math.floor(t/60)+':'+String(Math.floor(t%60)).padStart(2,'0'):'0:00';
 function sync(){ $('play').textContent=v.paused?'▶':'Ⅱ';$('big').hidden=!v.paused||v.ended;$('mute').textContent=v.muted?'🔇':'🔊';$('time').textContent=fmt(v.currentTime)+' / '+fmt(v.duration);$('seek').value=v.duration?v.currentTime/v.duration*1000:0; }
 ['play','pause','timeupdate','loadedmetadata','volumechange','ended'].forEach(e=>v.addEventListener(e,sync));
 ['waiting','seeking'].forEach(e=>v.addEventListener(e,()=>$('buffer').hidden=false));['playing','seeked','canplay','pause','error'].forEach(e=>v.addEventListener(e,()=>$('buffer').hidden=true));
 stage.addEventListener('contextmenu',e=>e.preventDefault());v.addEventListener('dragstart',e=>e.preventDefault());
 $('full').onclick=()=>{if(document.fullscreenElement)document.exitFullscreen().catch(()=>{});else if(stage.requestFullscreen)stage.requestFullscreen().catch(()=>{});else if(v.webkitEnterFullscreen)v.webkitEnterFullscreen()};
 $('theatre').onclick=()=>document.body.classList.toggle('rb77-theatre');if($('theme'))$('theme').onclick=()=>document.body.classList.toggle('rb77-dark');
 document.addEventListener('keydown',e=>{if(document.getElementById('learning')?.hidden)return; if(/INPUT|SELECT|BUTTON|TEXTAREA|A/.test(e.target.tagName)||e.ctrlKey||e.altKey||e.metaKey)return; if(e.code==='Space'){e.preventDefault();play()}else if(e.key==='ArrowLeft')seek(-10);else if(e.key==='ArrowRight')seek(10);else if(e.key.toLowerCase()==='m')v.muted=!v.muted;else if(e.key.toLowerCase()==='f')$('full').click()});
 const quality=$('quality');function levels(){const h=window.rb77Hls;if(!h||!h.levels.length)return;quality.replaceChildren(new Option('Auto','-1'),...h.levels.map((l,i)=>new Option(l.height?l.height+'p':'Source '+(i+1),String(i))));quality.value='-1';quality.onchange=()=>h.currentLevel=Number(quality.value)}
 v.addEventListener('loadedmetadata',levels);if(window.rb77Hls)window.rb77Hls.on(Hls.Events.MANIFEST_PARSED,levels);
 new MutationObserver(()=>{$('bar').value=parseFloat($('percent').textContent)||0}).observe($('percent'),{childList:true,subtree:true,characterData:true});sync();
})();
