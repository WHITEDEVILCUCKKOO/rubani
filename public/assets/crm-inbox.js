(() => {
 const root=document.querySelector('.rb615-inbox'); if(!root)return;
 root.querySelectorAll('[data-message]').forEach(row=>{
 const dialog=document.getElementById('rb615-msg-'+row.dataset.message);
 row.addEventListener('click',()=>dialog.showModal());
 dialog.querySelectorAll('[data-close]').forEach(b=>b.addEventListener('click',()=>dialog.close()));
 let pending=false;
 dialog.querySelectorAll('[data-state]').forEach(b=>b.addEventListener('click',async()=>{
 if(pending)return; pending=true; b.disabled=true;
 try {const body=new URLSearchParams({csrf:root.dataset.csrf,action:b.dataset.state,message_id:row.dataset.message});
 const res=await fetch('crm.php?module=contact_messages',{method:'POST',body,credentials:'same-origin'});const data=await res.json();if(!res.ok||!data.ok)throw Error();location.reload();}
 catch(e){alert('Could not update message. Please retry.');pending=false;b.disabled=false;}
 }));
 dialog.addEventListener('close',async()=>{
 if(!row.classList.contains('rb615-new')||root.dataset.canRead!=='1'||pending)return;
 pending=true; const error=document.getElementById('rb615-error');
 try {const body=new URLSearchParams({csrf:root.dataset.csrf,action:'mark_read',message_id:row.dataset.message});
 const res=await fetch('crm.php?module=contact_messages',{method:'POST',body,credentials:'same-origin'}); const data=await res.json(); if(!res.ok||!data.ok)throw Error();
 row.classList.remove('rb615-new');row.querySelector('.rb615-dot').hidden=true;row.querySelector('.rb615-label').textContent='Read';document.getElementById('rb615-unread').textContent=data.unread;const nav=document.getElementById('rb615-nav-count');if(nav){nav.textContent=data.unread;nav.hidden=!data.unread;}error.hidden=true;
 if(new URLSearchParams(location.search).get('status')==='new')location.reload();
 }catch(e){error.textContent='Could not mark message as read. Open and close it again to retry.';error.hidden=false;}finally{pending=false;}
 });
 });
})();
