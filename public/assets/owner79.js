'use strict';
document.querySelectorAll('.rb79-form').forEach(form=>{
 const items=[...form.querySelectorAll('.rb79-item')];
 const search=form.querySelector('.rb79-search'), filter=form.querySelector('.rb79-filter');
 const refresh=()=>{const q=search.value.trim().toLowerCase(), mode=filter.value;items.forEach(item=>{const checked=item.querySelector('input').checked;item.hidden=!(item.dataset.code.toLowerCase().includes(q)&&(mode==='all'||mode==='assigned'&&checked||mode==='unassigned'&&!checked||mode==='recent'&&item.dataset.recent==='1'));});form.querySelectorAll('.rb79-group').forEach(g=>g.hidden=![...g.querySelectorAll('.rb79-item')].some(i=>!i.hidden));form.querySelector('.rb79-count').textContent=items.filter(i=>i.querySelector('input').checked).length+' / '+items.length+' selected';};
 search.addEventListener('input',refresh);filter.addEventListener('change',refresh);form.addEventListener('change',refresh);
 form.addEventListener('click',e=>{const b=e.target.closest('[data-rb79]');if(!b)return;const list=items.filter(i=>!i.hidden&&(b.dataset.rb79!=='group'||b.closest('.rb79-group').contains(i)));const value=b.dataset.rb79==='all'||b.dataset.rb79==='group'&&!list.every(i=>i.querySelector('input').checked);list.forEach(i=>i.querySelector('input').checked=value);refresh();});
 refresh();
});
