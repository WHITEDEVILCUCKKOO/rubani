(() => {
 const dialogs = [...document.querySelectorAll('dialog[data-rb09c-id]')];
 const date = new Date().toLocaleDateString('en-CA', {timeZone:'Asia/Kolkata'});
 const key = d => 'rb09c-popup-' + d.dataset.rb09cId;
 const store = d => d.dataset.frequency === 'daily' ? localStorage : sessionStorage;
 const value = d => d.dataset.frequency === 'daily' ? date : '1';
 const eligible = d => { try { return d.dataset.frequency === 'always' || store(d).getItem(key(d)) !== value(d); } catch { return true; } };
 const next = () => { const d = dialogs.shift(); if (!d) return; if (!eligible(d) || typeof d.showModal !== 'function') return next();
 setTimeout(() => { if (!eligible(d)) return next(); d.showModal(); try { if(d.dataset.frequency !== 'always') store(d).setItem(key(d),value(d)); } catch {} d.addEventListener('close',next,{once:true}); }, Number(d.dataset.delay)*1000); };
 next();
})();
