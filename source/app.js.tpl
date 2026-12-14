function guidedLines(code,walk){
 const lines=code.split('\n')
 return `<section class="stepRead"><div class="row"><strong>{{t5001}}</strong><div class="row end">${walk.map(([ln],i)=>`<button aria-label="{{t5002}} ${i+1}" aria-pressed="${!i}" onclick="selectLine(this,${i})">${i+1}</button>`).join('')}</div></div><div aria-live="polite">${walk.map(([ln,description],i)=>`<div class="stepText" ${i?'hidden':''}><small>{{t5003}} ${ln}</small><code dir="ltr">${esc(lines[ln-1].trim())}</code><p>${inlineRead(description)}</p></div>`).join('')}</div></section>`
}
function selectLine(el,i){
 const panel=el.closest('.stepRead')
 panel.querySelectorAll('button').forEach((b,j)=>b.setAttribute('aria-pressed',String(i===j)))
 panel.querySelectorAll('.stepText').forEach((b,j)=>b.hidden=i!==j)
}
function inlineRead(s){
 const tokens=current.id==='1-1'
 if(tokens)s=s.replace(/(?:\[\p{L}+\] ){1,}\[\p{L}+\]/gu,seq=>seq.split(' ').length<=3?seq.replaceAll(' ','\u00a0'):seq)
 const pattern=/\x60([^\x60\n]+)\x60|\*\*([^*\n]+)\*\*|\[([\p{L}]{1,14})\]|(?<![\p{L}\d_])(?:[a-zA-Z]\w*_[a-zA-Z]\w*|[a-zA-Z]\w*\(\)|[\w-]+\.(?:py|mjs|json|yaml|txt))\b/gu
 let start=0,out=''
 for(const m of s.matchAll(pattern)){
   out+=esc(s.slice(start,m.index))
   if(m[2])out+='<strong>'+esc(m[2])+'</strong>'
   else if(m[3])out+=tokens?'<span class="unitToken">'+esc(m[0])+'</span>':esc(m[0])
   else out+='<code>'+esc(m[1]||m[0])+'</code>'
   start=m.index+m[0].length
 }
 return out+esc(s.slice(start))
}
function reading(s){
 return s.trim().split(/\n\s*\n/).map(x=>{
   const lines=x.split('\n')
   if(lines.every(l=>l.startsWith('- ')))return '<ul class="readList">'+lines.map(l=>'<li>'+inlineRead(l.slice(2))+'</li>').join('')+'</ul>'
   const style=/^\*\*[^*\n]+\*\*$/.test(x)?'readSub':current.id==='1-1'&&x.startsWith('[')?'mergeRule':''
   return '<p class="'+style+'">'+inlineRead(x)+'</p>'
 }).join('')
}

function jump(id){
 const target=document.getElementById(id)
 if(target){target.scrollIntoView({block:'start'});target.tabIndex=-1;target.focus({preventScroll:true})}
}
function lessonNav(l){
return `<div class="guide"><details><summary>{{t1}}</summary>${l.blocks.map(([h],i)=>`<button onclick="jump('part${i}')">${i+1}. ${esc(h)}</button>`).join('')}<button onclick="jump('practice')">{{t2}}</button></details><button class="blue" onclick="jump('lab')">${icon('lab',17)}{{t3}}</button><button onclick="dictionary()">{{t4}}</button></div>`
}
let listing=0
function snippet(code){
 const run=current.runs?.[++listing]
 return `${run&&current.walk?guidedLines(code,current.walk):""}<div class="example"><div class="row between"><small>${run?(run.file.endsWith('.mjs')?'Node.js · ':'Python · ')+esc(run.file):'{{t5}}'}</small>${run&&current.sim?`<button class="end" data-file="${esc(run.file)}" onclick="saveSource(this)">{{t830}}</button>`:''}<button onclick="copyExample(this)">{{t6}}</button></div><pre tabindex="0">${esc(code)}</pre></div>${run?`<details class="result"><summary>{{t7}}</summary><pre>${esc(run.out)}</pre></details>`:''}`
}
async function copyExample(btn){
 const p=btn.parentNode.nextElementSibling
 try{await navigator.clipboard.writeText(p.textContent);btn.textContent='{{t8}}'}catch{
 const r=document.createRange(),s=getSelection();r.selectNodeContents(p);s.removeAllRanges();s.addRange(r);btn.textContent='{{t9}}/⌘ + C'
 }
 setTimeout(()=>btn.textContent='{{t6}}',3000)
}
function content(l){
 listing=0
 const after=l.sim?Math.min(l.blocks.length-1,4):({'1-0':0,'1-1':3,'1-2':4,'1-3':4,'5-2':3,'15-1':1})[l.id]??2
 const labBox='<div id="lab"></div>'
 return (after?'':labBox)+l.blocks.map(([h,b,c],i)=>`<h2 id="part${i}">${esc(h)}</h2>${reading(b)}${c?snippet(c):''}${i+1===Math.min(after,l.blocks.length)?labBox:''}`).join('')
}
function dictionary(term=''){
 const words=Object.keys(glossary).sort((a,b)=>a.localeCompare(b))
 modal.innerHTML=`<div class="row between"><h3>{{t4}}</h3><button class="icon" title="{{t10}}" onclick="modal.close()">${icon('close')}</button></div><input id="lookup" type="search" placeholder="{{t11}}"><div id="definitions"></div>`
 const input=$('#lookup')
 function show(){
 const q=input.value.trim().toLowerCase()
 let list=words.filter(k=>[k,...glossary[k]].join(' ').toLowerCase().includes(q))
 if(words.includes(input.value))list=[input.value]
 $('#definitions').innerHTML=list.map(k=>`<div class="definition"><strong class="blue">${esc(k)}</strong> · ${esc(glossary[k][0])}<p>${esc(glossary[k][1])}</p></div>`).join('')||'{{t12}}.'
 }
 input.onkeydown=e=>{if(e.key==='Escape'){e.preventDefault();modal.close()}};input.oninput=show;input.value=term;show();modal.showModal();modal.scrollTop=0;input.focus();input.select()
}
function terms(){
 const seen=new Set()
 for(const p of article.querySelectorAll('article>p,article>.readList>li')){
 for(const node of Array.from(p.childNodes)){
 if(node.nodeType!==3)continue
 let t=node.textContent,start=0,frag=document.createDocumentFragment()
 for(const m of t.matchAll(/(?<![\p{L}\d_])[\p{L}][\p{L}0-9@-]*(?:\/[A-Z]+)?(?![\p{L}\d_])/gu)){
 let w=m[0]
 if(w.length===1&&current.id!=="1-2")continue
 if(!Object.hasOwn(glossary,w))w=w[0].toUpperCase()+w.slice(1)
 if(!Object.hasOwn(glossary,w)||seen.has(w))continue
 seen.add(w);frag.append(t.slice(start,m.index))
 const b=document.createElement('button');b.textContent=m[0];b.className='term';b.title=glossary[w][0];b.onclick=()=>dictionary(w);frag.append(b)
 start=m.index+w.length
 }
 if(start){frag.append(t.slice(start));node.replaceWith(frag)}
 }
 }
}

const $=s=>document.querySelector(s),article=$('article'),side=$('aside'),modal=$('dialog')
const names=['','{{t13}}','{{t14}}','{{t15}}','{{t16}}','MCP {{t17}}','RAG {{t18}}','{{t19}}','{{t20}}','LLMOps {{t21}}','{{t22}}','{{t23}}','{{t24}}','{{t25}}','{{t26}}','{{t27}}']
const paths={search:'M18 10a8 8 0 1 1-16 0 8 8 0 1 1 16 0M16 16l6 6',mark:'M5 21V5q0-2 2-2h10q2 0 2 2v16l-7-5z',moon:'M21 13A9 9 0 0 1 11 3a9 9 0 1 0 10 10Z',sun:'M17 12a5 5 0 1 1-10 0 5 5 0 1 1 10 0M12 1v2m0 18v2M1 12h2m18 0h2M4 4l2 2m12 12 2 2M4 20l2-2M18 6l2-2',down:'M6 9l6 6 6-6',right:'M9 6l6 6-6 6',arrow:'M3 12h17m-7-7 7 7-7 7',play:'M6 4l13 8-13 8Z',reset:'M4 10a8 8 0 1 1 1 7M4 4v6h6',close:'M5 5l14 14M5 19 19 5',menu:'M3 6h18M3 12h18M3 18h18',lab:'M9 3h6M10 3v7L4 19q-1 2 2 2h12q3 0 2-2l-6-9V3M8 14h8',check:'M4 12l5 5L20 6',clock:'M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0M12 6v6l4 2'}
const icon=(k,n=19,fill=false)=>`<svg aria-hidden="true" width="${n}" height="${n}" viewBox="0 0 24 24" fill="${fill?'currentColor':'none'}" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="${paths[k]}"/></svg>`
const pad=i=>String(i).padStart(2,'0'),esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;'),fmt=s=>esc(s).replace(/\x60([^\x60]+)\x60/g,'<code>$1</code>')
for(const [n,def] of Object.entries(catalog))names[+n]=def.name
const lessons=Object.entries(chapters).flatMap(([c,list])=>list.map((l,i)=>Object.assign(l,{c:+c,i,id:c+'-'+i})))
let seed=92011
for(let l of lessons){
 const correct=l.options[l.answer]
 for(let j=l.options.length-1;j>0;j--){
  seed=seed*16807%2147483647
  let k=seed%(j+1)
  ;[l.options[j],l.options[k]]=[l.options[k],l.options[j]]
 }
 l.answer=l.options.indexOf(correct)
}
let state={done:{},marks:{},notes:{},projects:{},last:'1-0'},current,view,expanded,timeout
try{Object.assign(state,JSON.parse(localStorage.getItem('ai-book1')))}catch{}
function save(){try{localStorage.setItem('ai-book1',JSON.stringify(state))}catch{$('#warning').hidden=false}}
function toggleMenu(){document.body.classList.toggle('open')}
function go(id){modal.close();document.body.classList.remove('open'); if(location.hash==='#'+id)render();else location.hash=id}
function topbar(){
document.body.classList.toggle('dark',!!state.dark)
$('header').innerHTML=`<button class="mobile icon" onclick="toggleMenu()" aria-label="{{t28}}">${icon('menu')}</button>
<button class="brand" onclick="go('1-0')"><svg width="35" height="38" viewBox="0 0 36 38"><path fill="#1245cf" d="M0 26l18-10 18 10-18 10Z"/><path fill="#4387ff" stroke="var(--paper)" stroke-width="1.6" d="M0 19l18-10 18 10-18 10Z"/><path fill="#2763f5" stroke="var(--paper)" stroke-width="1.6" d="M0 12L18 2l18 10-18 10Z"/><path fill="#75ceff" d="M18 2v10L0 12Z"/></svg>AI {{t29}}</button>
<nav>${['{{t30}}','{{t31}}','{{t32}}','{{t827}}'].map((s,i)=>`<button onclick="go('${[state.last,'projects','plan','frameworks'][i]}')" class="${i===view?'selected':''}">${s}</button>`).join('')}</nav>
<div class="row end tools"><button class="search" aria-label="{{t33}}" onclick="popup(true)">${icon('search',17)}<span>{{t33}}</span><kbd>⌘ K</kbd></button><button class="icon" title="{{t34}}" onclick="popup(false)">${icon('mark',21)}</button><button class="icon" title="{{t35}}" onclick="state.dark=!state.dark;save();topbar()">${icon(state.dark?'sun':'moon',21)}</button></div>`
}
function sidebar(){
const done=lessons.filter(l=>state.done[l.id]).length,pct=Math.round(done/lessons.length*100)
side.innerHTML=`<div class="progress"><div class="row between">{{t36}} <span class="blue">${pct}%</span></div><div class="track"><i style="width:${pct}%"></i></div><div class="row between" style="margin-top:7px;gap:4px"><small>${done} {{t37}} ${lessons.length} {{t38}}</small><button class="blue" style="font-size:13px" onclick="review()">{{t39}} ↗</button></div></div><button class="frameworkTitle" onclick="go('frameworks')">{{t829}}${icon("arrow",16)}</button><div class="cap row between">{{t28}}<button class="blue" style="font-size:13px" onclick="dictionary()">{{t4}}</button></div>`+names.map((n,c)=>c?`${c===16?'<div class="cap">{{t831}}</div>':''}<button class="chapter ${current.c===c&&!view?'selected':''}" aria-expanded="${expanded===c}" onclick="expand(${c})"><span>${pad(c)}</span>${n}<span class="end">${icon(expanded===c?'down':'right',15)}</span></button>${expanded===c?`<div class="sub">${chapters[c].map(l=>`<button class="lesson ${l===current&&!view?'selected':''} ${state.done[l.id]?'done':''}" onclick="go('${l.id}')">${esc(l.title)}${state.done[l.id]?icon('check',14):''}</button>`).join('')}</div>`:''}`:'').join('')
}
function expand(c){expanded=expanded===c?0:c;sidebar();side.querySelectorAll('.chapter')[c-1].scrollIntoView({block:'nearest'})}
function bookmark(){const id=current.id;state.marks[id]=!state.marks[id];save();updateMark()}
function updateMark(){let b=$('#mark');b.title=state.marks[current.id]?'{{t40}}':'{{t41}}';b.innerHTML=icon('mark',20,state.marks[current.id]);b.classList.toggle('blue',!!state.marks[current.id])}
function review(){
modal.innerHTML=`<div class="row between"><h3>{{t39}}</h3><button class="icon" title="{{t10}}" onclick="modal.close()">${icon('close')}</button></div><p>{{t42}}.</p>${names.map((n,c)=>c?`<details><summary>${pad(c)} · ${n}</summary><small>${c===13?'{{t43}}':c===14?'{{t44}}':'{{t45}}'}</small>${chapters[c].map(l=>`<button class="item" onclick="go('${l.id}')">${state.done[l.id]?'✓ ':''}${esc(l.title)}<small>${esc(l.tags.join(' · '))}</small></button>`).join('')}</details>`:'').join('')}`
modal.showModal()
}
function popup(search){
modal.innerHTML=`<div class="row between"><h3>${search?'{{t46}}':'{{t34}}'}</h3><button class="icon" title="{{t10}}" onclick="modal.close()">${icon('close')}</button></div>${search?'<input type="search" placeholder="{{t47}}" oninput="results(this.value)">':''}<div id="results"></div>`
results(search?'':null);modal.showModal();modal.querySelector('input')?.focus()
}
function results(q){
const found=lessons.filter(l=>q===null?state.marks[l.id]:(names[l.c]+JSON.stringify(l)+(state.notes[l.id]||'')).toLowerCase().includes(q.trim().toLowerCase()))
$('#results').innerHTML=found.map(l=>`<button class="item" onclick="go('${l.id}')"><small>${pad(l.c)} · ${names[l.c]}</small>${esc(l.title)}</button>`).join('')||(q===null?'{{t48}}.':'{{t49}}.')
}
function choose(i){
let l=current,ok=i===l.answer
if(ok&&!state.done[l.id]){state.done[l.id]=true;save();sidebar()}
$('#quiz').innerHTML=l.options.map((o,j)=>`<button class="option ${i===j?(ok?'good':'bad'):''}" onclick="choose(${j})"><b>${String.fromCharCode(65+j)}</b>${fmt(o)}</button>`).join('')+`<div aria-live="polite">${i==null?'':`<div class="${ok?'good':'bad'}"><strong>${ok?'{{t50}}':'{{t51}}.'}</strong> ${fmt(l.why)}</div>`}</div>`
}
const editor=id=>`<textarea rows="4" placeholder="{{t52}}" aria-label="{{t53}}" oninput="state.notes['${id}']=this.value;save()">${esc(state.notes[id]||'')}</textarea><small>{{t54}}</small>`
function lesson(l){
let n=lessons.indexOf(l),next=lessons[n+1],prev=lessons[n-1]
article.innerHTML=`<div class="row between"><div class="row crumb"><b>{{t55}} ${pad(l.c)}</b>${icon('right',14)}${names[l.c]}${icon('right',14)}{{t56}} ${l.i+1} {{t37}} ${chapters[l.c].length}</div><button id="mark" class="icon" onclick="bookmark()"></button></div>
${l.sim?extraRun(l):""}<h1>${esc(l.title)}</h1><p class="lead">${inlineRead(l.intro)}</p>
${lessonNav(l)}
${content(l)}
${l.code?snippet(l.code):''}
${l.links?.length?`<details><summary>{{t57}}</summary>${l.links.map(([t,url])=>`<a href="${url}" target="_blank" rel="noopener">${esc(t)} ↗</a><br>`).join('')}</details>`:''}
${routesFor(l)}<section id="practice" class="box"><h3>{{t58}}</h3>${reading(l.task)}${editor(l.id)}<details><summary>{{t59}}</summary>${reading(l.solution)}</details></section>
<section class="box"><h3>{{t60}}</h3><p>${fmt(l.q)}</p><div id="quiz"></div><small>{{t61}}.</small></section>
<div class="next">${prev?`<button class="secondary" onclick="go('${prev.id}')">← {{t62}}</button>`:''}<button class="primary end" onclick="go('${next?.id||'projects'}')">${next?'{{t63}}':'{{t64}}'} ${icon('arrow')}</button></div>`
terms();updateMark();choose(null);if(state.done[l.id])$('#quiz').insertAdjacentHTML('beforebegin','<div class="good">{{t65}}.</div>');lab(l)
}
function render(){
clearTimeout(timeout)
let id=location.hash.slice(1)||state.last
view=id==='frameworks'?3:id==='plan'?2:id==='projects'?1:0
current=lessons.find(l=>l.id===(view?state.last:id))||lessons[0]
expanded=current.c;state.last=current.id;topbar();sidebar()
if(view===3)openShelf();else if(view===1)projectsPage();else if(view===2)planPage();else lesson(current)
document.title=(view===3?'{{t828}}':view===1?'{{t31}}':view===2?'{{t32}}':current.title)+' · AI {{t29}}'
side.querySelector('.lesson.selected')?.scrollIntoView({block:'nearest'})
window.scrollTo(0,0);save()
}
document.body.insertAdjacentHTML('beforeend','<div id="warning" class="bad" hidden style="position:fixed;bottom:0;right:0">{{t66}}.</div>')
addEventListener('keydown',e=>{if((e.metaKey||e.ctrlKey)&&e.key.toLowerCase()==='k'){e.preventDefault();popup(true)}if(e.key==='Escape')document.body.classList.remove('open')})
addEventListener('hashchange',render);render()
