(() => {
'use strict';
const root=document.querySelector('.rb612'); if(!root)return;
const layout=root.querySelector('[data-rb612-start]'); if(!layout)return;
// Update the countdown and visible status without exposing private event data.
const start=Number(layout.dataset.rb612Start),end=Number(layout.dataset.rb612End);
const clock=root.querySelector('.rb612-clock');
function tick(){const now=Math.floor(Date.now()/1000), upcoming=now<start, done=now>=end;let remaining=Math.max(0,(upcoming?start:end)-now);root.querySelector('[data-rb612-status]').textContent=done?'Completed':upcoming?'Upcoming':'Ongoing';root.querySelector('[data-rb612-clock-label]').textContent=done?'Event completed':upcoming?'Event starts in':'Event ends in';root.querySelector('[data-rb612-book]').textContent=done?'Event Ended':upcoming?(layout.dataset.rb612Paid==='1'?'Book Now':'Register Now'):'Event is Live';clock.hidden=done;for(const [unit,divisor] of [['days',86400],['hours',3600],['minutes',60],['seconds',1]]){clock.querySelector(`[data-rb612-unit="${unit}"]`).textContent=String(Math.floor(remaining/divisor)).padStart(2,'0');remaining%=divisor;}}
tick();setInterval(tick,1000);
const url=new URL(location.pathname,location.origin);url.searchParams.set('slug',new URLSearchParams(location.search).get('slug')||'');
root.querySelector('[data-rb612-copy]').addEventListener('click',async()=>{try{await navigator.clipboard.writeText(url.href);root.querySelector('[data-rb612-feedback]').textContent='Link copied.';}catch{root.querySelector('[data-rb612-feedback]').textContent='Copy the address from your browser.';}});
root.querySelector('[data-rb612-whatsapp]').addEventListener('click',()=>window.open('https://wa.me/?text='+encodeURIComponent(url.href),'_blank','noopener,noreferrer'));
if('IntersectionObserver' in window){const observer=new IntersectionObserver(entries=>{entries.forEach(entry=>{if(entry.isIntersecting){entry.target.classList.add('rb612-reveal');observer.unobserve(entry.target);}});});root.querySelectorAll('.rb612-panel').forEach(el=>observer.observe(el));}
})();
