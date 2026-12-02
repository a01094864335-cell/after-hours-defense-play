'use strict';
// Selected direction 10. Presentation only: no economy or save-schema changes.
(()=>{
 if(typeof document.createElement!=='function')return;
 const q=s=>document.querySelector(s),battle=q('#battle');if(!battle)return;
 const enterScreen=setScreen;setScreen=function(...args){const result=enterScreen.apply(this,args);if(args[0]==='battle')BattlePresentation.resize();return result};
 battle.classList.add('fullbody');q('#battle-back').textContent='←';q('#skill-help').textContent='';q('#skill-help').title='직원 스킬 정보';
 const boss=document.createElement('aside');boss.className='fullbody-boss';boss.innerHTML='<img alt="" data-motion="static-battle-selection"><canvas width="180" height="180"></canvas><b></b><div class="fullbody-hp"><i></i><span></span></div>';battle.append(boss);
 const clock=document.createElement('span');clock.className='fullbody-clock';clock.textContent='◷';clock.setAttribute('aria-hidden','true');battle.append(clock);
 const supportEmpty=document.createElement('span');supportEmpty.className='fullbody-support-empty';supportEmpty.textContent='지원 미편성';battle.append(supportEmpty);
 const actions=document.createElement('nav');actions.className='fullbody-actions';actions.setAttribute('aria-label','전투 도구');battle.append(actions);
 const upgrade=q('#upgrade-open');upgrade.innerHTML='<span aria-hidden="true">⚒</span> 장비';actions.append(upgrade);
 const inventory=document.createElement('button');inventory.id='fullbody-items';inventory.type='button';actions.append(inventory);
 const trash=q('#board-trash');if(trash)actions.append(trash);
 const sheet=document.createElement('dialog');sheet.id='fullbody-inventory';sheet.innerHTML='<header><h2>전투 아이템</h2><button type="button" aria-label="아이템 닫기">×</button></header><p>사용할 아이템을 선택하세요</p>';document.body.append(sheet);
 const itemButtons=q('.item-buttons');sheet.append(itemButtons);let resume=false,availableItems=new Set();
 inventory.onclick=()=>{availableItems=new Set(Object.keys(itemCatalog).filter(k=>!q('#item-'+k).disabled));resume=playing&&!paused&&!ended;if(resume)paused=true;sync();sheet.showModal();sync()};
 sheet.querySelector('header button').onclick=()=>sheet.close();
 sheet.addEventListener('close',()=>{if(resume&&!ended)paused=false;resume=false;sync();inventory.focus()});
 itemButtons.addEventListener('click',e=>{const b=e.target.closest('button');if(!b||b.disabled)return;sheet.close();});
 // Legacy item handlers need the board running; close and resume before dispatch.
 itemButtons.addEventListener('click',e=>{if(e.target.closest('button')&&!e.target.closest('button').disabled&&resume){paused=false;}},true);
 const buff=document.createElement('span');buff.className='fullbody-buff';battle.append(buff);
 const originalSync=sync;
 sync=function(){originalSync();
  const en=document.documentElement.lang.startsWith('en');
  const live=enemies.find(e=>e.type==='boss'&&e.hp>0&&!e.escaped&&!e.decoy),def=live?bossDefinition(live):plannedBoss(wave+1);
  const portrait=boss.querySelector('img'),sprite=boss.querySelector('canvas'),hasPortrait=def&&['aegis','chrono'].includes(def.id);uiProp(portrait,'hidden',!hasPortrait);uiProp(sprite,'hidden',!def||hasPortrait);
  if(hasPortrait){const src='assets/battle-fullbody/'+def.id+'.webp';if(portrait.getAttribute('src')!==src)portrait.src=src;}
  if(def&&!hasPortrait){const key=def.file;boss.dataset.key=key;const paint=()=>{if(boss.dataset.key!==key)return;const c=sprite.getContext('2d');c.clearRect(0,0,180,180);Motion.draw(c,key,90,170,150,0);};paint();const im=Motion.preload(key);if(im&&!im.complete)im.decode().then(paint).catch(()=>{});}

  uiText(boss.querySelector('b'),live?(GameLanguage?.t(def.short)||def.short):(!playing?(en?'PREPARE':'당직 준비'):def?(en?'NEXT · ':'다음 · ')+(GameLanguage?.t(def.short)||def.short):(en?'NIGHT SHIFT':'야간 근무 중')));
  const hp=(live?Math.max(0,Math.min(100,live.hp/live.max*100)):0)+'%';if(boss.querySelector('i').style.width!==hp)boss.querySelector('i').style.width=hp;
  uiText(boss.querySelector('.fullbody-hp span'),live?Math.ceil(live.hp/live.max*100)+'%'+(live.shield>0?(en?' · Shield':' · 방패'):''):(en?'Next boss · ':'다음 군단장 · ')+((Math.floor(wave/5)+1)*5)+' WAVE');
  uiText(inventory,(en?'Items ':'아이템 ')+Object.keys(itemCatalog).reduce((n,k)=>n+itemCount(k),0));uiProp(inventory,'disabled',ended);
  uiProp(supportEmpty,'hidden',!!(playing?activeMerc:meta.equipped));uiText(supportEmpty,en?'No support':'지원 미편성');
  if(trash)uiProp(trash,'hidden',false);
  uiText(buff,guaranteedMerge?(en?'Merge guard ×':'합성 보장 ×')+Number(guaranteedMerge):(en?'Same staff · same rank':'같은 직원 · 같은 등급 합성'));
  if(sheet.open&&resume)for(const k of Object.keys(itemCatalog))uiProp(q('#item-'+k),'disabled',!availableItems.has(k)||!!saveWarning||itemCount(k)<1||ended);
 };
 battle.addEventListener('pointerdown',e=>{const b=e.target.closest('button');if(!b||b.disabled||matchMedia('(prefers-reduced-motion: reduce)').matches)return;b.animate([{scale:'1'},{scale:'.94',filter:'brightness(1.25)'},{scale:'1.04'},{scale:'1'}],{duration:220,easing:'ease-out'});});
 sync();BattlePresentation.resize();
})();
