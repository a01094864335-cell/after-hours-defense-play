'use strict';
// Selected direction 10. Presentation only: no economy or save-schema changes.
(()=>{
 if(typeof document.createElement!=='function')return;
 const q=s=>document.querySelector(s),battle=q('#battle');if(!battle)return;
 battle.classList.add('fullbody');q('#battle-back').textContent='←';
 const boss=document.createElement('aside');boss.className='fullbody-boss';boss.innerHTML='<img alt="" data-motion="static-battle-selection"><canvas width="180" height="180"></canvas><b></b><div class="fullbody-hp"><i></i><span></span></div>';battle.append(boss);
 const clock=document.createElement('span');clock.className='fullbody-clock';clock.textContent='◷';clock.setAttribute('aria-hidden','true');battle.append(clock);
 const supportEmpty=document.createElement('span');supportEmpty.className='fullbody-support-empty';supportEmpty.textContent='지원 미편성';battle.append(supportEmpty);
 const actions=document.createElement('nav');actions.className='fullbody-actions';actions.setAttribute('aria-label','전투 도구');battle.append(actions);
 const upgrade=q('#upgrade-open');upgrade.innerHTML='<span aria-hidden="true">⚒</span> 장비';actions.append(upgrade);
 const inventory=document.createElement('button');inventory.id='fullbody-items';inventory.type='button';actions.append(inventory);
 const trash=q('#board-trash');if(trash)actions.append(trash);
 const sheet=document.createElement('dialog');sheet.id='fullbody-inventory';sheet.innerHTML='<header><h2>전투 아이템</h2><button type="button" aria-label="아이템 닫기">×</button></header><p>사용할 아이템을 선택하세요</p>';document.body.append(sheet);
 const itemButtons=q('.item-buttons');sheet.append(itemButtons);let resume=false;
 inventory.onclick=()=>{resume=playing&&!paused&&!ended;if(resume)paused=true;sync();sheet.showModal()};
 sheet.querySelector('header button').onclick=()=>sheet.close();
 sheet.addEventListener('close',()=>{if(resume&&!ended)paused=false;resume=false;sync();inventory.focus()});
 itemButtons.addEventListener('click',e=>{const b=e.target.closest('button');if(!b||b.disabled)return;sheet.close();});
 // Legacy item handlers need the board running; close and resume before dispatch.
 itemButtons.addEventListener('click',e=>{if(e.target.closest('button')&&!e.target.closest('button').disabled&&resume){paused=false;}},true);
 const buff=document.createElement('span');buff.className='fullbody-buff';battle.append(buff);
 const originalSync=sync;
 sync=function(){originalSync();
  const live=enemies.find(e=>e.type==='boss'&&e.hp>0&&!e.escaped&&!e.decoy),def=live?bossDefinition(live):plannedBoss(wave+1);
  const portrait=boss.querySelector('img'),sprite=boss.querySelector('canvas'),hasPortrait=def&&['aegis','chrono'].includes(def.id);portrait.hidden=!hasPortrait;sprite.hidden=!def||hasPortrait;
  if(hasPortrait){const src='assets/battle-fullbody/'+def.id+'.webp';if(portrait.getAttribute('src')!==src)portrait.src=src;}
  if(def&&!hasPortrait){const key=def.file;boss.dataset.key=key;const paint=()=>{if(boss.dataset.key!==key)return;const c=sprite.getContext('2d');c.clearRect(0,0,180,180);Motion.draw(c,key,90,170,150,0);};paint();const im=Motion.preload(key);if(im&&!im.complete)im.decode().then(paint).catch(()=>{});}

  boss.querySelector('b').textContent=live?def.short:(!playing?'당직 준비':def?'다음 · '+def.short:'야간 근무 중');
  boss.querySelector('i').style.width=(live?Math.max(0,Math.min(100,live.hp/live.max*100)):0)+'%';
  boss.querySelector('.fullbody-hp span').textContent=live?Math.ceil(live.hp/live.max*100)+'%'+(live.shield>0?' · 방패':''):'다음 군단장 · '+((Math.floor(wave/5)+1)*5)+' WAVE';
  inventory.textContent='아이템 '+Object.keys(itemCatalog).reduce((n,k)=>n+itemCount(k),0);inventory.disabled=ended;
  supportEmpty.hidden=!!(playing?activeMerc:meta.equipped);
  if(trash)trash.hidden=false;
  buff.textContent=guaranteedMerge?'합성 보장 ×'+Number(guaranteedMerge):'같은 직원 · 같은 등급 합성';
  const u=board[selected];q('#skill').hidden=false;
  q('#battle-selected-name').textContent=u?(staffRecords.find(r=>r.id===kinds[u.type].file)?.name||kinds[u.type].name):'직원 선택';
 };
 battle.addEventListener('pointerdown',e=>{const b=e.target.closest('button');if(!b||b.disabled||matchMedia('(prefers-reduced-motion: reduce)').matches)return;b.animate([{scale:'1'},{scale:'.94',filter:'brightness(1.25)'},{scale:'1.04'},{scale:'1'}],{duration:220,easing:'ease-out'});});
 sync();BattlePresentation.resize();
})();
