function stack(){
let dots='',lines=''
const levels=[3,5,4,3],pos=(i,j)=>[58+43*i,92+26*(j-(levels[i]-1)/2)]
levels.forEach((v,i)=>{for(let j=0;j<v;j++){
let [x,y]=pos(i,j)
if(i)for(let k=0;k<levels[i-1];k++)lines+=`<path d="M${pos(i-1,k)} L${x} ${y}" stroke="#528bff" opacity=".55" fill="none"/>`
dots+=`<circle cx="${x}" cy="${y}" r="6" fill="url(#orb)" stroke="#d3eaff" stroke-width="1.5"/>`
}})
return `<svg viewBox="0 0 245 184" width="100%" aria-label="{{t67}}"><defs><linearGradient id="glass" x2="1" y2="1"><stop stop-color="#b3ebff" stop-opacity=".5"/><stop offset="1" stop-color="#1960ff" stop-opacity=".25"/></linearGradient><radialGradient id="orb" cx=".35" cy=".2" r=".78"><stop stop-color="#90ddff"/><stop offset=".6" stop-color="#377eff"/><stop offset="1" stop-color="#1244ce"/></radialGradient></defs>
<path d="M3 92h46m-9-6 7 6-7 6m155-6h44m-7-6 7 6-7 6" fill="none" stroke="#699aff" stroke-width="1.8"/>
${levels.map((_,i)=>`<path transform="translate(${58+43*i} 92)" d="M-14 -53 Q-14 -64 -5 -68 L9 -75 Q16 -78 16 -68 V54 Q16 63 9 67 L-6 75 Q-14 78 -14 69 Z" fill="url(#glass)" stroke="#639eff"/>`).join('')}
${lines}${dots}<g id="pulse"></g></svg>`
}
function panel(title,body,controls=''){
$('#lab').innerHTML=`<section class="lab"><div class="labtop">${icon('lab',20)}${title}<button class="icon end" title="{{t68}}" onclick="view===1?restartMap():lab(current)">${icon('reset',17)}</button></div>${body}${controls?`<div class="controls">${controls}</div>`:''}</section>`
}
const num=(n,k=1)=>n.toLocaleString('ru-RU',{maximumFractionDigits:k})
function generation(advanced){
let seq=['{{t69}}','{{t70}}','—'],a=[['{{t71}}','{{t72}}','{{t73}}','{{t74}}'],['. ', ',',' {{t75}}','!'],['{{t76}}',' {{t77}}',' {{t78}}',' {{t79}}']],base=[[.72,.16,.08,.04],[.65,.2,.1,.05],[.6,.25,.1,.05]],step=0,probs
panel('{{t80}}',`<div class="scene"><div><small>{{t81}}</small><div class="tokens" id="tokens"></div></div><div>${stack()}<small>{{t82}}</small></div><div><small>{{t83}}</small><div class="bars"></div></div></div><div id="info" class="small" style="padding:0 23px 15px" aria-live="polite"></div>`,`<label for="temp">{{t84}}</label><input id="temp" type="range" min=".1" max="2" step=".1" value="1"><output></output>${advanced?'<label>Top-K <select id="tk"><option>4</option><option>3</option><option>2</option><option>1</option></select></label><label>Top-P <select id="tp"><option>1</option><option>0.9</option><option>0.7</option><option>0.5</option></select></label>':''}<button id="generate" class="primary end">${icon('play',15,true)}{{t83}}</button>`)
function draw(){
let t=+$('#temp').value,k=+($('#tk')?.value||4),p=+($('#tp')?.value||1)
$('output').textContent=t.toFixed(1).replace('.',',')
let normalize=x=>x.map(v=>v/x.reduce((a,b)=>a+b,0))
probs=normalize(base[step].map((x,i)=>i<k?x**(1/t):0))
let sum=0;probs=normalize(probs.map(v=>{let keep=sum<p;sum+=v;return keep?v:0}))
$('.bars').innerHTML=a[step].map((s,i)=>`<div class="bar"><span>${s}</span><div><i style="width:${100*probs[i]}%"></i></div><span>${Math.round(100*probs[i])}%</span></div>`).join('')
$('#info').textContent=step?'{{t85}} «'+seq.at(-1)+'». {{t86}}.':'{{t87}}. '+(advanced?'{{t88}}.':'{{t89}}.')
}
function tokens(){$('#tokens').innerHTML=seq.map(x=>`<span class="token">${x}</span>`).join('')}
tokens();draw()
$('#lab .controls').oninput=draw
$('#generate').onclick=()=>{
let r=Math.random(),idx=probs.findIndex(x=>(r-=x)<0),word=a[step][Math.max(0,idx)]
if(!matchMedia('(prefers-reduced-motion: reduce)').matches)$('#pulse').innerHTML=[-26,0,26].map(y=>`<circle r="5" fill="#04b6ff"><animateMotion dur=".5s" path="M5 92 L58 ${92+y} L101 ${92-y} L144 ${92+y} L187 92 L240 92"/></circle>`).join('')
$('#generate').disabled=true
timeout=setTimeout(()=>{
seq.push(word);tokens();step++
if(step===2){a[2]=word===','?[' {{t90}}',' {{t91}}',' {{t92}}',' {{t93}}']:word===' {{t75}}'?[' {{t94}}',' {{t95}}',' {{t96}}',' {{t97}}']:['{{t76}}',' {{t77}}',' {{t78}}',' {{t79}}']}
if(step===3){$('#info').textContent='{{t98}} '+(word==='{{t76}}'?'{{t99}}.':'{{t100}}.')+' {{t101}}.';$('.bars').innerHTML='{{t102}}';$('#generate').innerText='{{t103}}';$('#generate').onclick=()=>generation(advanced);$('#lab .controls').oninput=null;document.querySelectorAll('#lab input,#lab select').forEach(x=>x.disabled=true)}
else draw()
$('#generate').disabled=false
},480)
}
}
function calculator(title,spec,compute){
panel(title,'<div class="demo" aria-live="polite"></div>',spec.map(([s,min,max,v,step=1],i)=>`<div class="row"><label for="v${i}">${s}</label><input type="range" id="v${i}" min="${min}" max="${max}" value="${v}" step="${step}"><output id="o${i}"></output></div>`).join(''))
function change(){
let vals=spec.map((_,i)=>{let x=+$('#v'+i).value;$('#o'+i).textContent=num(x,2);return x})
let [message,...rows]=compute(...vals)
$('.demo').innerHTML=rows.map(([s,p])=>`<div class="row between"><b>${s}</b><output>${num(p,2)}%</output></div><div class="track" style="height:12px;margin:6px 0 15px"><i style="width:${Math.min(100,Math.max(0,p))}%"></i></div>`).join('')+`<p>${message}</p>`
}
$('#lab .controls').oninput=change;change()
}
function walk(title,steps){
let i=0,playing=false,arch=view===1||current.id==='15-1'
panel(title,'<div class="flow"></div><div class="demo" aria-live="polite"></div>',`<button id="back" class="secondary">←</button><button id="auto" class="secondary">${icon('play',14)}{{t104}}</button><button id="step" class="primary end">{{t105}} →</button>`)
function draw(){
clearTimeout(timeout)
if(arch){
const box=$('#lab .flow')||$('#lab .arch')
box.className='arch'
const node=j=>`<button class="secondary ${j===i?'selected':''} ${j<3||j===6?'full':''}" data-num="${j}">${steps[j][0]}</button>`
box.innerHTML=`${node(0)}<small>↓</small>${node(1)}<small>↓</small>${node(2)}<small>↙　　　 ↓ 　　　↘</small>${node(3)}${node(4)}${node(5)}<small>↘　　　 ↓ 　　　↙</small>${node(6)}`
}else $('.flow').innerHTML=steps.map(([s],j)=>`<button class="secondary ${i===j?'selected':''}" data-num="${j}">${s}</button>`).join(' → ')
$('.demo').innerHTML=`<p style="animation:pop .25s">${fmt(steps[i][1])}</p>`
$('#step').textContent=i===steps.length-1?'{{t106}}':'{{t105}} →'
$('#back').disabled=i===0;$('#auto').innerText=playing?'{{t107}}':'▷ {{t104}}'
if(playing)timeout=setTimeout(()=>{if(i===steps.length-1)playing=false;else i++;draw()},5500)
}
$('.flow').onclick=e=>{if(e.target.dataset.num!=null){i=+e.target.dataset.num;playing=false;draw()}}
$('#step').onclick=()=>{i=(i+1)%steps.length;draw()}
$('#back').onclick=()=>{i--;draw()}
$('#auto').onclick=()=>{playing=!playing;if(playing&&i===steps.length-1)i=0;draw()}
draw()
}
function lab(l){
clearTimeout(timeout)
if(l.sim)return frameworkLab(l)
const calc=calculator
switch(l.id){
case '15-1':return restartMap()
case '1-4':return memory()
case '6-4':return codeSearch()
case '7-5':return benchmark()
case '7-2':return calc('{{t108}}',[['{{t109}}',0,100,60,5]],t=>{
let all=[[98,1],[95,1],[88,0],[82,1],[74,1],[72,0],[64,1],[59,0],[53,0],[42,1],[31,0],[21,0]],shown=all.filter(([p])=>p>=t),tp=shown.filter(x=>x[1]).length
return ['{{t110}} '+tp+'. {{t111}} — '+shown.length+'. {{t112}}. '+(shown.length?'':'{{t113}}.'),...(shown.length?[['{{t114}}',100*tp/shown.length]]:[]),['{{t115}}',100*tp/8]]
})
case '7-4':return calc('{{t116}}',[['{{t117}}',100,3000,100,100]],n=>{let margin=196*Math.sqrt((.72*.28+.78*.22)/n);return ['{{t118}} '+num(6-margin)+' {{t119}} '+num(6+margin)+' {{t120}}. '+(margin>=6?'{{t121}}.':'{{t122}}.'),['{{t123}}',72],['{{t124}}',78]]})
case '3-2':return calc('{{t125}}',[['{{t126}}',1,6,3],['{{t127}}',1,20,4]],(w,t)=>{let time=Math.ceil(6/w)*8+t;return ['{{t128}} '+w+' {{t129}} '+time+' {{t130}} '+(48+t)+'. {{t131}}.',['{{t132}}',100*time/(48+t)]]})
case '9-3':return walk('{{t133}}',[['{{t134}}','{{t135}}.'],['{{t136}}','{{t137}}.'],['{{t138}}','{{t139}}.'],['{{t140}}','{{t141}}.']])
case '13-1':return walk('{{t142}}',[['{{t143}}','{{t144}}.'],['{{t145}}','A {{t146}}.'],['{{t147}}','{{t148}}.'],['{{t149}}','{{t150}}.']])

case '1-0':case '1-3':return generation(l.i===3)
case '2-2':return calc('{{t151}}',[['{{t152}}',0,8000,4000,100],['{{t153}}',500,4000,2000,100]],(f,r)=>{let n=f+r+1200;return ['{{t154}}. '+(n>8192?'{{t155}} '+(n-8192)+' {{t156}}.':'{{t157}} '+(8192-n)+' {{t158}}.'),['{{t159}}',100*n/8192]]})
case '3-0':return walk('{{t160}}',[['{{t161}}','{{t162}}.'],['{{t163}}','{{t164}}.'],['{{t165}}','{{t166}}.'],['{{t167}}','{{t168}}.'],['{{t169}}','{{t170}}.']])
case '5-1':return walk('{{t171}}',[['initialize','{{t172}}.'],['initialized','{{t173}}.'],['tools/list','{{t174}}.'],['tools/call','{{t175}} = get_issue {{t176}} = {"key":"DEV-7"}. {{t177}}.'],['{{t153}}','{{t178}}.']])
case '6-1':return calc('{{t179}}',[['{{t180}}',0,180,35]],a=>{let s=Math.cos(a*Math.PI/180);return [`<svg width="100%" height="150" viewBox="0 0 300 150"><path d="M15 130H285 M150 10V145" stroke="var(--line)"/><path d="M150 130h115" stroke="#02b094" stroke-width="4"/><g transform="rotate(-${a} 150 130)"><path d="M150 130h100" stroke="var(--blue)" stroke-width="4"/><circle cx="250" cy="130" r="6" fill="var(--blue)"/></g></svg>cos(${a}°) = ${num(s,3)}. {{t181}}.`]})
case '7-1':return calc('{{t182}}',[['{{t183}}',0,100,70],['{{t184}}',1,10,3]],(p,k)=>['{{t185}} − (1 − p)ᵏ {{t186}}ᵏ. {{t187}}.',['Pass@k',100*(1-(1-p/100)**k)],['Pass^k',100*(p/100)**k]])
case '9-1':return calc('{{t188}}',[['{{t189}}',100,5000,900,100],['{{t190}}',5,150,50]],(t,v)=>{let total=t/1000+199/v;return ['{{t191}} '+num(total,2)+' {{t192}}.',['{{t193}}',t/10/total],['{{t194}}',100*199/v/total]]})
case '10-0':return calc('{{t195}}',[['{{t196}}',5,100,60],['{{t197}}',5,100,90]],(a,b)=>[`{{t198}} ${num(600/a,2)} {{t75}} ${num(800/b,2)} ₽ {{t199}}. ${600*b===800*a?'{{t200}}.':600*b<800*a?'{{t201}}.':'{{t202}}.'}`,['{{t203}}',a],['{{t204}}',b]])
case '12-0':return calc('{{t205}}',[['{{t206}}',0,100,30],['{{t207}}, ×',1,30,10]],(p,s)=>[`{{t208}} ${num(100-p+p/s,2)}. {{t209}} — <b>${num(100/(100-p+p/s),2)}×</b>. {{t210}}.`,['{{t211}}',100-p],['{{t212}}',p/s]])
case '13-0':return calc('{{t213}}',[['{{t214}}',1,70,8],['{{t215}}',4,16,8,4]],(p,b)=>{let gb=p*1e9*b/8/2**30;return ['{{t216}} '+num(gb,2)+' {{t217}}. '+(gb>=24?'{{t218}}.':'{{t219}} '+num(24-gb,2)+' {{t220}}.'),['{{t221}}',100*gb/24]]})
}
if(l.i===0&&flows[l.c])return walk(...flows[l.c]);return extended(l)
}
function codeSearch(){
panel('{{t222}}','<div class="demo"><p>{{t223}}.</p><div class="flow"></div><div id="matches" aria-live="polite"></div></div>')
let modes=[['{{t224}}','{{t225}}','payments/retry.py · retry_payment\norders/submit.py · submit_order','{{t226}}.'],['{{t227}}','retry_payment','payments/retry.py · def retry_payment(order)\ndocs/old.md · retry_payment {{t228}}\nworker.py · from payments.retry import retry_payment as retry','{{t229}}.'],['{{t230}}','{{t231}}','worker.py · from payments.retry import retry_payment as retry\nworker.py · retry(order)','{{t232}}.']]
function show(i){let [,q,hits,why]=modes[i];$('.flow').innerHTML=modes.map(([s],j)=>`<button data-mode="${j}" class="secondary ${i===j?'selected':''}">${s}</button>`).join('');$('#matches').innerHTML=`<b>${q}</b><pre>${hits}</pre><p>${why}</p>`}
$('.flow').onclick=e=>{if(e.target.dataset.mode!=null)show(+e.target.dataset.mode)};show(0)
}
function benchmark(){
panel('{{t233}}','<div class="demo"><p>{{t234}}.</p><div class="row"><code>return x</code><select aria-label="{{t235}}" id="op"><option>&lt;</option><option>&lt;=</option><option>&gt;</option><option>&gt;=</option><option>==</option><option>!=</option></select><code>10</code><button class="primary" id="run">{{t236}}</button></div><div id="checks" aria-live="polite"></div></div>')
let runs=0
$('#op').onchange=()=>$('#checks').innerHTML=''
$('#run').onclick=()=>{
let f=[x=>x<10,x=>x<=10,x=>x>10,x=>x>=10,x=>x===10,x=>x!==10][$('#op').selectedIndex],pub=f(8)&&!f(11),hidden=Array.from({length:31},(_,i)=>i).filter(i=>f(i)!==(i<=10))
$('#checks').innerHTML=`<div class="${pub?'good':'bad'}">{{t237}} ${pub?'{{t238}}':'{{t239}}'}</div><div class="${hidden.length?'bad':'good'}">${hidden.length?'{{t240}} = '+hidden[0]+'. {{t241}}.':'{{t242}}.'}</div>{{t184}} — ${++runs}`
}
}
function memory(){
panel('{{t243}}','<div class="demo"><div id="cache"></div><p id="cacheMsg"></p></div>','<button class="primary" id="append">{{t244}}</button><button class="secondary" id="edit">{{t245}}</button>')
let n=3
function draw(shared){
$('#cache').innerHTML=`<div class="flow">${Array.from({length:n},(_,i)=>`<span class="token" style="${i>=shared?'background:var(--blue);color:var(--paper)':''}">K${i+1} V${i+1}</span>`).join('')}</div>`
$('#cacheMsg').innerText='{{t246}} — '+shared+'. {{t247}} — '+(n-shared)+'. {{t248}}.'
$('#append').disabled=n>=10
}
$('#append').onclick=()=>draw(n++);$('#edit').onclick=()=>draw(0);draw(0)
}

function bpe(){
panel('BPE · {{t249}}',`<div class="demo">
<label for="corpus">{{t250}}</label>
<input id="corpus" maxlength="160" class="field" value="{{t251}}">
<small>{{t252}}.</small>
<div class="row"><label for="bpeLimit">{{t253}}</label><input id="bpeLimit" type="range" min="1" max="12" value="2"><output id="limit"></output></div><div id="pairs" aria-live="polite"></div>
<div class="row"><button id="undo" class="secondary">← {{t62}}</button><button id="merge" class="primary">{{t254}}</button></div>
<div class="testzone"><label for="word">{{t255}}</label>
<input id="word" class="field" value="{{t256}}" maxlength="40"><div id="encoded"></div></div></div>`)
let corpus,rules=[]
const chips=(tokens,winner)=>tokens.map((t,i)=>`<span class="piece ${winner&&((winner[0]===t&&winner[1]===tokens[i+1])||(winner[1]===t&&winner[0]===tokens[i-1]))?'hot':''}">${esc(t)}</span>`).join('')
const split=s=>Array.from(s.normalize('NFC'))
function apply(tokens,[a,b]){
 let out=[]
 for(let i=0;i<tokens.length;i++){
 if(tokens[i]===a&&tokens[i+1]===b){out.push(a+b);i++}
 else out.push(tokens[i])
 }
 return out
}
function encode(){
 const word=split($('#word').value.trim().replace(/\s/g,'')),result=rules.reduce(apply,word)
 const vocab=[...new Set(corpus.flat()),...rules.map(([a,b])=>a+b)]
 const ids=result.map(t=>vocab.includes(t)?vocab.indexOf(t):'?')
 const bytes=[...new TextEncoder().encode(word.join(''))]
 const unknown=[...new Set(word.filter(c=>!corpus.some(w=>w.includes(c))))]
 $('#encoded').innerHTML=word.length?`<div class="pieces">${chips(result)}</div><b>${word.length} → ${result.length}</b> · {{t257}} ${rules.length} {{t258}}.<br>{{t259}} — [${ids.join(', ')}]<br><small>${unknown.length?'{{t260}} '+esc(unknown.join(', '))+'. {{t261}}.':'{{t262}}.'}</small><details><summary>{{t263}}</summary><p>{{t264}}.</p><div class="pieces">${vocab.map((t,i)=>`<span class="piece">${i} → ${esc(t)}</span>`).join('')}</div><p>{{t265}} — ${bytes.length}. {{t266}} [${bytes.join(', ')}]. {{t267}}.</p></details>`:'{{t268}}.'
}
function draw(){
 const words=corpus.map(w=>rules.reduce(apply,w)),counts=new Map()
 for(let w of words)for(let j=1;j<w.length;j++){
 let pair=[w[j-1],w[j]],key=JSON.stringify(pair)
 if(!counts.has(key))counts.set(key,{pair,n:0})
 counts.get(key).n++
 }
 let max=+$('#bpeLimit').value
 $('#limit').textContent=max
 const full=rules.length>=max
 let list=[...counts.values()].sort((a,b)=>b.n-a.n),best=list[0]
 let groups=new Map()
 for(let row of words){let k=JSON.stringify(row);groups.set(k,(groups.get(k)||0)+1)}
 $('#pairs').innerHTML=`<div class="pairgrid"><div><b>{{t269}}</b>${[...groups].map(([key,n])=>`<div class="pieces">${chips(JSON.parse(key),full?null:best?.pair)} <small>× ${n}</small></div>`).join('')}</div>
 <div><b>{{t270}}</b>${list.slice(0,6).map(({pair,n},i)=>`<div class="freq"><span>${esc(pair.join(' + '))}</span><div class="track"><i style="width:${n/best.n*100}%;opacity:${i?.42:1}"></i></div>${n}</div>`).join('')}${list.length>6?'<small>{{t271}}.</small>':''}</div></div>
 <small>{{t272}} · ${rules.length}</small><div class="pieces">${rules.map(([a,b],i)=>`<span class="piece">${i+1}. ${esc(a+' + '+b+' → '+a+b)}</span>`).join('')||'{{t273}}.'}</div>
 <p>{{t274}} — <b>${words.flat().length}</b> {{t37}} ${corpus.flat().length}. {{t275}} — ${new Set(corpus.flat()).size+rules.length}.</p>
 <p>${full?'{{t276}}.':best?'{{t277}} — <b>'+esc(best.pair.join(' + '))+'</b>. {{t278}} — '+best.n+'. {{t279}}.':words.length?'{{t280}}.':'{{t281}}.'}</p>`
 $('#merge').disabled=!best||full;$('#undo').disabled=!rules.length
 $('#merge').onclick=()=>{if(best){rules.push(best.pair);draw()}}
 encode()
}
function start(){corpus=$('#corpus').value.trim().split(/\s+/).filter(Boolean).map(split);rules=[];draw()}
$('#bpeLimit').oninput=()=>{rules=rules.slice(0,+$('#bpeLimit').value);draw()};$('#corpus').oninput=start;$('#word').oninput=encode;$('#undo').onclick=()=>{rules.pop();draw()};start()
}
function matrix(){
panel('{{t282}}',`<div class="demo"><p>{{t283}}.</p><div id="grid"></div>
<label><input id="masked" type="checkbox" checked> {{t284}}</label><div class="row"><label for="score">{{t285}}</label><input id="score" type="range" min="-3" max="4" step=".001" value="1.414"><output></output></div><div id="math" class="note" aria-live="polite"></div></div>`)
let r=2
function draw(){
 const w=['{{t286}}','{{t287}}','{{t288}}','{{t289}}'],masked=$('#masked').checked,x=+$('#score').value
 let raw=[[1,0,1,-1],[1,1,0,2],[0,0,0,2],[-1,0,1,1]]
 raw[r][0]=x
 $('#lab output').textContent=num(x,3)
 const table=raw.map((row,i)=>{let a=row.map((v,j)=>masked&&j>i?0:Math.exp(v));return a.map(v=>v/a.reduce((a,b)=>a+b,0))})
 $('#grid').innerHTML=`<div class="heat"><span></span>${w.map(t=>`<span>${t}</span>`).join('')}</div>`+table.map((row,i)=>`<button data-index="${i}" class="heat ${i===r?'active':''}"><b>${w[i]}</b>${row.map(v=>`<span style="background:rgba(38,94,239,${v?0.12+v*.85:0});${v>.65?'color:white':''}">${v?num(100*v,0)+'%':'×'}</span>`).join('')}</button>`).join('')
 let values=[1,0,1,2],weights=table[r]
 $('#math').innerHTML=`<b>{{t290}} «${w[r]}»</b><br>{{t291}} — ${raw[r].map((v,j)=>masked&&j>r?'−∞':num(v,3)).join(' · ')}.<br>{{t292}}<br>${weights.map((p,j)=>num(p,3)+' × '+values[j]).join(' + ')} ≈ <b>${num(weights.reduce((a,p,j)=>a+p*values[j],0),3)}</b>.<br><small>{{t293}}. ${masked?'{{t294}}.':'{{t295}}.'} {{t296}}.</small>`
}
$('#grid').onclick=e=>{let b=e.target.closest('button');if(b){r=+b.dataset.index;draw()}}
$('#masked').onchange=draw;$('#score').oninput=draw;draw()
}
function validator(mcp=false){
const vals=mcp?['{"number":42}','{"number":"42"}','{"number":43}','{"num":42}']:['{"city":"{{t71}}","country":"{{t297}}"}','{"city":2,"country":"{{t297}}"}','{"city":"{{t72}}","country":"{{t297}}"}','{"city":"{{t71}}",}']
panel(mcp?'{{t298}}':'{{t299}}',`<div class="demo"><p>${mcp?'{{t300}}.':'{{t301}}.'}</p><div class="row">${['{{t5}}','{{t302}}',mcp?'{{t303}}':'{{t304}}','{{t305}}'].map((s,i)=>`<button class="blue" data-example="${i}">${s}</button>`).join('')}</div><textarea class="field" rows="3" maxlength="1000" id="json" aria-label="JSON"></textarea><div id="pipeline" aria-live="polite"></div></div>`)
function draw(){
 let a,parse=true
 try{a=JSON.parse($('#json').value)}catch{parse=false}
 let ok=a&&typeof a==='object'&&!Array.isArray(a)&&(mcp?Object.keys(a).length===1&&Number.isInteger(a.number):Object.keys(a).length===2&&typeof a.city==='string'&&typeof a.country==='string')
 let real=ok&&(mcp?a.number===42:a.city==='{{t71}}'&&a.country==='{{t297}}')
 const messages=['{{t306}}', '{{t307}}',mcp?'{{t308}}':'{{t309}}']
 $('#pipeline').innerHTML=`<div class="row">${[parse,ok,real].map((v,i)=>`<span class="${i>0&&!(i===1?parse:ok)?'small':v?'good':'bad'}">${messages[i]} ${v?'✓':i>0&&!(i===1?parse:ok)?'—':'×'}</span>`).join('')}</div><p>${!parse?'{{t310}}.':!ok?'JSON {{t311}}.':mcp?real?'{{t312}}.':'{{t313}}.':real?'{{t314}}.':'{{t315}}.'}</p>`
}
function preset(i){$('#json').value=vals[i];draw()}
$('#lab').onclick=e=>{if(e.target.dataset.example!=null)preset(+e.target.dataset.example)}
$('#json').oninput=draw;preset(0)
}
function chunkLab(){
let words='{{t316}} .'.split(' ')
panel('{{t317}}',`<div class="demo"><p>{{t318}}.</p><div id="chunks"></div><p id="stat"></p></div>`,`<label for="size">{{t319}}</label><input id="size" type="range" min="4" max="16" value="8"><output id="s"></output><label for="over">{{t320}}</label><input id="over" type="range" min="0" max="7" value="0"><output id="o"></output>`)
function draw(){
 let size=+$('#size').value;$('#over').max=size-1
 let overlap=+$('#over').value,hits=0,total=0
 $('#s').textContent=size;$('#o').textContent=overlap
 let html=''
 for(let i=0;i<words.length;i+=size-overlap){
 let part=words.slice(i,i+size),hit=i<=7&&i+size>=14
 total+=part.length;hits+=+hit
 html+=`<div class="strip ${hit?'complete':''}"><small>${i+1}–${i+part.length}</small> ${part.map((w,j)=>i+j>=7&&i+j<14?`<strong class="blue">${w}</strong>`:w).join(' ')} ${hit?'✓':''}</div>`
 if(i+size>=words.length)break
 }
 $('#chunks').innerHTML=html;$('#stat').innerHTML=`{{t321}} — <b>${hits}</b>. {{t322}} ${total} {{t323}} ${words.length}. {{t324}} ${total-words.length}. {{t325}}.`
}
$('#lab .controls').oninput=draw;draw()
}
function traceLab(){
panel('{{t326}}',`<div class="demo"><p>{{t327}}.</p><div id="timeline"></div><p id="totals"></p></div>`,`<label><input id="parallel" type="checkbox" checked> {{t328}}</label><label for="delay">{{t329}}</label><input id="delay" type="range" min="50" max="900" value="450" step="50"><output></output>`)
function draw(){
 const d=+$('#delay').value,p=$('#parallel').checked,m=p?Math.max(300,d):300+d,total=m+500
 const rows=[['{{t330}}',0,total],['{{t331}}',0,300],['{{t332}}',p?0:300,d],['{{t82}}',m,400],['{{t167}}',m+400,100]]
 $('#timeline').innerHTML=rows.map(([t,start,len])=>`<div class="timeline"><small>${t}</small><span><i style="left:${start/17}%;width:${len/17}%"></i></span><b>${len}</b></div>`).join('')
 $('#totals').textContent='{{t333}} — '+(800+d)+' {{t334}} — '+total+' {{t335}}. '+(p?'{{t336}}.':'{{t337}}.')
 $('#lab output').textContent=d
}
$('#lab .controls').oninput=draw;draw()
}
function compare(title,question,options){
panel(title,`<div class="demo"><p>${question}</p><div class="switches">${options.map(([label],i)=>`<button class="secondary" data-case="${i}">${label}</button>`).join('')}</div><div id="effect" aria-live="polite"></div></div>`)
function draw(i){
 document.querySelectorAll('[data-case]').forEach((el,j)=>{el.classList.toggle('selected',i===j);el.setAttribute('aria-pressed',j===i)})
 let [,result,why]=options[i]
 $('#effect').innerHTML=`<div class="strip" style="animation:pop .25s">${fmt(result)}</div><p>${fmt(why)}</p>`
}
$('.switches').onclick=e=>{if(e.target.dataset.case!=null)draw(+e.target.dataset.case)};draw(0)
}
function gates(title,request,rules,success){
 panel(title,`<div class="demo"><p>${request}</p><div class="checks">${rules.map(([s,,v],i)=>`<label><input type="checkbox" class="gate" ${v?'checked':''}> ${s}</label>`).join('')}</div><div id="decision" aria-live="polite"></div></div>`)
 function draw(){
 const missing=rules.filter((_,i)=>!document.querySelectorAll('.gate')[i].checked)
 $('#decision').innerHTML=`<div class="${missing.length?'bad':'good'}"><strong>${missing.length?'{{t338}}':'{{t339}}'}</strong><br>${missing.length?missing.map(([,s])=>s).join('<br>'):success}</div>`
 }
 $('.checks').onchange=draw;draw()
}
function order(title,why,steps){
 let pending=steps.map((s,i)=>i).reverse(),done=[]
 if(steps.length>2)pending.push(pending.splice(1,1)[0])
 panel(title,`<div class="demo"><p>${why}</p><div id="built"></div><div class="switches"></div><div id="explain" aria-live="polite"></div></div>`)
 function draw(){
 $('#built').innerHTML=done.map(i=>`<div class="strip complete">${i+1}. ${steps[i][0]} ✓</div>`).join('')
 $('.switches').innerHTML=pending.map(i=>`<button class="secondary" data-idx="${i}">${steps[i][0]}</button>`).join('')
 }
 $('.switches').onclick=e=>{
 let i=+e.target.dataset.idx
 if(!Number.isInteger(i))return
 const ok=i===done.length
 if(ok){done.push(i);pending=pending.filter(j=>j!==i);draw()}
 $('#explain').innerHTML=`<div class="${ok?'good':'note'}">${ok?steps[i][1]:'{{t340}}. '+steps[i][2]}${pending.length?'':' {{t341}}.'}</div>`
 }
 draw()
}
function extended(l){
 const calc=calculator
 switch(l.id){
 case '1-1':return bpe()
 case '1-2':return matrix()
 case '1-5':return validator()
 case '2-0':return compare('{{t342}}','{{t343}}.',[
 ['{{t344}}','«{{t345}}.','{{t346}}.'],
 ['{{t347}}','«{{t348}}.','{{t349}}.'],
 ['{{t350}}','«{{t351}}.','{{t352}}.']])
 case '2-1':return order('{{t353}}','{{t354}}.',[
 ['{{t355}}','{{t356}}.',''],
 ['{{t357}}','{{t358}}.','{{t359}}.'],
 ['{{t360}}','{{t361}}.','{{t362}}.'],
 ['{{t363}}','{{t364}}.','{{t365}}.']])
 case '2-3':return compare('{{t366}}','{{t367}}.',[
 ['{{t368}}','{{t369}}.','{{t370}}.'],
 ['{{t371}}','«{{t372}}.','{{t373}}.'],
 ['{{t374}}','{{t375}} = {{t376}} • {{t377}} = {{t378}} • {{t379}} = {{t380}} • {{t381}} = {{t382}}.','{{t383}}.']])
 case '2-4':return gates('{{t384}}','{{t385}}',[
 ['{{t386}}','{{t387}}.',true],['{{t388}}','{{t389}}.'],['{{t390}}','{{t391}}.',true]],'{{t392}}.')
 case '3-1':return order('{{t393}}','{{t394}}.',[
 ['{{t395}}','{{t396}}.',''],
 ['{{t397}}','{{t398}}.','{{t399}}.'],
 ['{{t400}}','{{t401}}.','{{t402}}.'],
 ['{{t403}}','{{t404}}.','{{t405}}.']])
 case '3-3':return compare('{{t406}}','{{t407}}',[
 ['{{t408}}','{{t409}}.','{{t410}}.'],
 ['{{t411}}','{{t412}}.','{{t413}}.'],
 ['{{t414}}','{{t415}}.','{{t416}}.']])
 case '3-4':return calc('{{t417}}',[['{{t418}}',1,20,10],['{{t419}}',1,40,12],['{{t420}}',5,100,35,5]],(n,m,t)=>{let a=Math.min(n,Math.floor(m/2),Math.floor(t/5));return ['{{t421}} '+a+' {{t422}}.',['{{t423}}',a/n*100],['{{t424}}',200*a/m],['{{t425}}',500*a/t]]})
 case '3-5':return compare('{{t426}}','{{t427}}.',[
 ['{{t428}}','{{t429}}','{{t430}}.'],
 ['{{t431}}','{{t33}} ⇄ {{t432}}','{{t433}}.'],
 ['{{t434}}','{{t435}}','{{t436}}.']])
 case '4-1':return compare('{{t437}}','{{t438}}.',[
 ['{{t439}}','{{t440}}.','{{t441}}.'],
 ['{{t442}}','{{t443}}.','{{t444}}.'],
 ['{{t445}}','{{t446}}.','{{t447}}.']])
 case '4-2':return gates('{{t448}}','{{t449}}.',[
 ['{{t450}}','{{t451}}.',true],['{{t452}}','{{t453}}.'],['{{t454}}','{{t455}}.'],['{{t456}}','{{t457}}.',true]],'{{t458}}.')
 case '4-3':return calc('{{t459}}',[['{{t460}}',5,60,30],['{{t461}}',5,60,20],['{{t462}}',0,40,8]],(a,b,c)=>{let s=a+b,p=Math.max(a,b)+c;return ['{{t463}} — '+s+' {{t464}} — '+p+' {{t465}}. '+(s>p?'{{t466}} '+(s-p)+' {{t465}}.':'{{t467}}.'),['{{t468}}',p/s*100]]})
 case '4-4':return order('{{t469}}','{{t470}}.',[
 ['{{t471}}','{{t472}}.',''],['{{t473}}','{{t474}}.','{{t475}}.'],['{{t476}}','{{t477}}.','{{t478}}.'],['{{t479}}','{{t480}}.','{{t481}}.']])
 case '4-5':return gates('{{t482}}','{{t483}}.',[
 ['{{t484}}','{{t485}}.'],['{{t486}}','{{t487}}.',true],['{{t488}}','{{t489}}.']],'{{t490}}.')
 case '5-0':return compare('{{t491}}','MCP — {{t492}}.',[
 ['{{t493}}','{{t494}}://api/retries','{{t495}}.'],
 ['{{t496}}','{{t497}}=1200)','{{t498}}.'],
 ['{{t499}}','{{t500}}','{{t501}}.']])
 case '5-2':return validator(true)
 case '5-3':return gates('{{t502}}','{{t503}}.',[
 ['{{t504}}','{{t505}}.',true],['{{t506}}','{{t507}}.',true],['{{t508}}','{{t509}}.'],['{{t510}}','{{t511}}.']],'{{t512}}.')
 case '5-4':return order('{{t513}}','{{t514}}.',[
 ['{{t515}}','{{t516}}.',''],['{{t517}}','{{t518}}.','{{t519}}.'],['{{t520}}','{{t521}}.','{{t522}}.'],['{{t523}}','{{t524}}.','{{t525}}.']])
 case '6-0':return chunkLab()
 case '6-2':return calc('{{t526}}',[['{{t527}}',1,30,8],['{{t528}}',1,10,2]],(k,n)=>['{{t529}}.', ['{{t530}}',[2,7,17].filter(x=>x<=k).length/3*100],['{{t531}}',Math.min(n,[2,7,17].filter(x=>x<=k).length)/3*100]])
 case '6-3':return gates('{{t532}}','{{t533}}.',[
 ['{{t534}}','{{t535}}.'],['{{t536}}','{{t537}}.'],['{{t538}}','{{t539}}.',true]],'{{t540}}.')
 case '7-0':return compare('{{t541}}','{{t542}}.',[
 ['{{t543}}','{{t544}} ✓ · {{t545}} ×','{{t546}}.'],
 ['{{t547}}','{{t548}} ✓ · {{t549}} ✓ · {{t550}} ✓','{{t551}}.'],
 ['{{t552}}','{{t548}} ✓ · {{t553}} ×','{{t554}}.']])
 case '7-3':return calc('{{t555}}',[['{{t556}}',0,20,17],['{{t557}}',0,80,10]],(a,b)=>['{{t558}} '+(a+b)+'. {{t559}}.', ['{{t560}}',a+80-b],['{{t561}}',5*a],...(a+b?[['{{t562}}',a/(a+b)*100]]:[])])
 case '8-1':return compare('{{t563}}','{{t564}} > 1000 {{t565}} ≥ 1000. {{t566}}.',[
 ['{{t567}}','«{{t568}}.','{{t569}}.'],
 ['{{t570}}','«{{t571}}.','{{t572}}.'],
 ['{{t573}}','{{t574}}.','{{t575}}.']])
 case '8-2':return calc('{{t576}}',[['{{t577}}',0,10,6],['{{t578}}',0,10,5]],(d,f)=>{let u=20-d;return ['{{t579}} '+u+' {{t580}} '+(u-f)+' {{t581}}.',['{{t582}}',100*(u-f)/u],['{{t583}}',d*5]]})
 case '8-3':return order('{{t584}}','{{t585}}.',[
 ['{{t586}}','{{t587}}.',''],['{{t588}}','{{t589}}.','{{t590}}.'],['{{t591}}','{{t592}}.','{{t593}}.'],['{{t594}}','{{t595}}.','{{t596}}.']])
 case '9-0':return traceLab()
 case '9-2':return calc('{{t597}}',[['{{t598}}',0,100,20]],x=>['{{t599}}.',['{{t600}}',95-.45*x],['{{t601}}',95],['{{t602}}',50]])
 case '10-1':return calc('{{t603}}',[['{{t604}}',0,100,25],['{{t605}}',2,20,8]],(x,p)=>['{{t606}} '+(x*p)+' ₽. {{t607}} '+(100+x*p)+' ₽ {{t608}} '+(100*p)+' ₽ {{t609}}.',['{{t610}}',(100+x*p)/p]])
 case '10-2':return calc('{{t611}}',[['{{t612}}',1,200,40],['{{t613}}',1,10,4]],(k,p)=>['{{t614}} — '+num(120+k)+' {{t615}} — '+num(k*p)+' {{t616}}. '+(p===1?'{{t617}}.':'{{t618}} '+num(120/(p-1),2)+' {{t619}}.'),['{{t620}}',100*(120+k)/(k*p)]])
 case '11-1':return gates('{{t621}}','{{t622}}.',[
 ['{{t623}}','{{t624}}.',true],['{{t625}}','{{t626}}.'],['{{t627}}','{{t628}}.'],['{{t629}}','{{t630}}.',true]],'{{t631}}.')
 case '11-2':return gates('{{t632}}','{{t633}}.',[
 ['{{t634}}','{{t635}}.'],['{{t636}}','{{t637}}.'],['{{t638}}','{{t639}}.']],'{{t640}}.')
 case '11-3':return compare('{{t641}}','{{t642}}.',[
 ['{{t643}}','{{t644}}.','{{t645}}.'],
 ['{{t646}}','{{t647}}.','{{t648}}.'],
 ['{{t649}}','{{t650}}.','{{t651}}.']])
 case '12-1':return calc('{{t652}}',[['{{t653}}',0,48,20],['{{t654}}',1,16,6]],(w,c)=>['{{t655}} — '+(w+c+4)+' {{t656}}.', ['{{t657}}',100*w/(w+c+4)],['{{t332}}',100*c/(w+c+4)],['{{t658}}',400/(w+c+4)]])
 case '12-2':return calc('{{t659}}',[['{{t660}}',0,300,120],['{{t661}}',0,100,60]],(h,f)=>{let v=2*h*f/100;return ['{{t662}} — '+num(v)+' {{t663}} = '+num((v-150)/1.5)+'%. {{t664}}.', ['{{t665}}',v/1.5]]})
 case '13-2':return calc('{{t666}}',[['{{t667}}',1,50,12],['{{t668}}',10,500,100,10]],(r,n)=>{let k=Math.ceil(r*n/700);return ['{{t669}} '+r*n+' ÷ 700 ≈ '+num(r*n/700,2)+'. {{t670}} — '+k+' {{t671}}.',['{{t672}}',r*n/(10*k)]]})
 case '14-1':return calc('{{t673}}',[['{{t674}}',512,8192,4096,512],['{{t675}}',1,128,16]],(d,r)=>['{{t676}} '+num(d*d)+' {{t677}} '+num(2*d*r)+' = 2 × '+d+' × '+r+'. {{t678}}.',['{{t679}}',200*r/d]])
 case '14-2':return compare('{{t680}}','{{t681}}.',[
 ['{{t682}}','{{t683}}.','{{t684}}.'],
 ['{{t685}}','{{t686}}.','{{t687}}.'],
 ['{{t688}}','{{t689}}.','{{t690}}.']])
 case '15-2':return gates('{{t691}}','{{t692}}.',[
 ['{{t693}}','{{t694}}.'],['{{t695}}','{{t696}}.'],['{{t697}}','{{t698}}.',true],['{{t699}}','{{t700}}.']],'{{t701}}.')
 }
}

