function openShelf(group=0){
 const groups=['{{t836}}','{{t837}}','{{t838}}','{{t839}}','{{t840}}']
 article.innerHTML=`<div class="cap blue">{{t841}}</div>
 <h1>{{t842}}</h1><p class="lead">{{t843}}.</p>
 <div class="shelfTabs">${groups.map((s,i)=>`<button class="${i===group?'primary':'secondary'}" onclick="openShelf(${i})">${s}</button>`).join('')}</div>
 <details class="quick"><summary>{{t844}}</summary>
 <p>{{t845}}.</p>
 <p>{{t846}}.</p>
 <p>{{t847}}.</p></details>
 <div class="library">${Object.entries(catalog).filter(([n,d])=>!group||group===d.group).map(([n,d])=>{
 const list=chapters[n],done=list.filter(l=>state.done[l.id]).length,first=list.find(l=>!state.done[l.id])||list[0]
 return `<section><div class="row between"><small>${n} · ${d.lang}</small><small>${done} / ${list.length}</small></div><h3><button onclick="go('${first.id}')">${esc(d.name)} ${icon('arrow',18)}</button></h3><p>${esc(d.desc)}</p>
 <div>${list.map((l,i)=>`<button class="mini" onclick="go('${l.id}')"><span>${state.done[l.id]?'✓':i+1}</span>${esc(l.title)}</button>`).join('')}</div></section>`
 }).join('')}</div>`
 window.scrollTo(0,0)
}
function routesFor(l){
 let options=Object.keys(catalog).filter(k=>catalog[k].base===l.id)
 return options.length?`<section class="bridge"><strong>{{t848}}</strong>${refs(options)}</section>`:''
}
function saveSource(btn){
 const el=document.createElement('a')
 el.download=btn.dataset.file
 const url=URL.createObjectURL(new Blob([btn.closest('.example').querySelector('pre').textContent+'\n'],{type:'text/plain;charset=utf-8'}))
 el.href=url;el.click();setTimeout(()=>URL.revokeObjectURL(url),2000)
}
function extraRun(l){
 const r=Object.values(l.runs)[0]
 return `<div class="fileline"><button class="blue" onclick="go('frameworks')">← {{t849}}</button><small>${catalog[l.c].lang} · frameworks/${l.c}/${esc(r.file)}</small></div>`
}
function frameworkLab(l){
 const s=l.sim
 if(s.inputs){
  calculator(s.title,s.inputs,(a,b)=>estimate(l.id,a,b))
  const sliderUpdate=$('#lab .controls').oninput
  $('#lab .controls').oninput=()=>{sliderUpdate();contractLab(l.id);promptBench(l.id)}
  contractLab(l.id);promptBench(l.id)
  $('#lab .demo').insertAdjacentHTML('beforebegin','<div class="experiment">{{t850}}</div>')
  return
 }
 compare(s.title,s.question,s.options)
 $('#lab .demo').insertAdjacentHTML('afterbegin','<div class="experiment">{{t851}}</div>')
 const config={
 '16-0':['{{t852}}','  PyTest {{t853}} ',v=>[v.trim().toLowerCase(),v.toLowerCase().includes('pytest')?'tests':'triage','END']],
 '16-1':['{{t854}}',2,1,3,n=>[...([9,10,11].slice(0,Math.min(n,2)).map(v=>'≤ '+v+(v===10?' ✓':' ×'))),n>=2?'{{t855}}':'{{t856}}']],
 '17-1':['{{t857}}',42,38,47,n=>['status('+n+')',n===42?'{{t858}}':n===43?'{{t859}}':'{{t860}}','call_1']],
 '18-1':['{{t861}}',42,38,47,n=>['tools/call',n===42?'failed':n===43?'passed':'{{t862}}','isError = '+(n!==42&&n!==43)]],
 '18-2':['{{t863}}',42,38,47,n=>['build',n===42?'{{t864}}':n===43?'{{t865}}':'{{t866}}']],
 '19-1':['{{t867}}',11,0,20,n=>['fits(12)',n>=12?'{{t868}}':'{{t869}}']],
 '21-1':['{{t870}}','{{t871}}',v=>['lookup',v.toLowerCase().includes('{{t872}}')?'billing':'unknown',v.toLowerCase().includes('{{t873}}')?'payments':'manual']],
 '17-2':['{{t874}}',2,1,4,n=>[...['{{t875}}','{{t876}}','{{t877}}'].slice(0,n),n>=3?'{{t878}}':'{{t879}}']],
 '18-0':['{{t880}}','42',v=>{let n;try{n=JSON.parse(v)}catch{return ['JSON ×']}return [typeof n,n===42?'failed':n===43?'passed':'{{t881}}',n===42||n===43?'{{t882}}':'{{t883}}']}],
 '19-2':['{{t884}}',15,0,30,n=>n>=20?['2 × 10','{{t885}}']:['2 × 10 ×','{{t886}}',n>=10?'1 × 10 ✓':'{{t887}}']],
 '20-1':['{{t888}}',3,1,4,n=>['text-start',...['{{t889}}: ','{{t890}}','finish · stop'].slice(0,n-1),n===4?'{{t891}}':'{{t892}}']],
 '20-2':['{{t893}}',1,1,3,n=>['status','down',n<2?'{{t894}}':'{{t895}}: down']],
 '21-2':['{{t896}}','{{t897}}',v=>v.toLowerCase().includes('{{t898}}')?['triage','billing','payments']:['triage','unknown','manual']],
 '22-1':['{{t899}}',42,-3,50,n=>n<1?['{{t900}}','{{t901}}','{{t902}}']:['Busy','1 {{t903}}','{{t904}} '+n]],
 '23-2':['{{t905}}',2,1,3,n=>['{{t906}}','v'+n,['','A · {{t907}}','B · {{t908}}','{{t909}}'][n]]],
 '24-0':['{{t910}}','{{t911}}',v=>['route',v.toLowerCase().includes('{{t912}}')?'pay':'ship']]
 }[l.id]
 contractLab(l.id);revisit(l.id);promptBench(l.id)
 if(!config)return
 const [title,initial,min,max,f]=config,typed=typeof initial==='string'
 $('#lab .demo').insertAdjacentHTML('beforeend',`<div class="try"><label for="tryval">${title}</label> <output></output><input id="tryval" ${typed?'class="field" type="text" maxlength="80"':`type="range" min="${min}" max="${max}"`}><div id="trail" aria-live="polite"></div><small>${l.id==='16-1'?'{{t913}}.':l.id==='18-0'?'{{t914}}.':l.id==='20-1'?'{{t915}}.':'{{t916}}.'}</small></div>`)
 const el=$('#tryval');el.value=initial
 function update(){
 let path=typed?min(el.value):f(+el.value)
 $('.try output').textContent=typed?'':el.value
 $('#trail').innerHTML=path.map((t,i)=>`<span style="animation-delay:${i*80}ms">${esc(t||'∅')}</span>`).join(' → ')
 }
 el.oninput=update;update()
}
function estimate(id,a,b){
 const pct=x=>num(100*x,2)+'%',ratio=(s,x)=>[s,100*x],ok=(v,y,n)=>v?y:n
 switch(id){
 case '25-0':return ['{{t917}} '+b+' {{t918}} — '+(5*b)+' {{t919}}.',ratio('{{t920}}',a/20),ratio('{{t921}}',(a+b)/20)]
 case '25-1':{let f=2*a/(a+b+2);return ['F1 = 2 × '+a+' / ('+a+' + '+b+' + 2). '+ok(f>=.7,'{{t922}}.','{{t923}}.'),ratio('F1',f)]}
 case '25-2':return [ok(b&&a===10,'{{t924}}.',ok(a>=8&&!b,'{{t925}}.','{{t926}}.')),ratio('{{t927}}',a/10)]
 case '26-0':{let v=String(a)+(b?' ':'');return ['{{t928}} «'+v+'». {{t929}}.',ratio('ExactMatch',Number(v==='2')),ratio('StringPresence',Number(v.includes('2')))]}
 case '26-1':return ['{{t930}} — '+(a+b)+'. '+(a+b?'{{t931}}.':'{{t932}}.'),...(a+b?[ratio('{{t933}}',a/(a+b))]:[]),ratio('{{t934}}',a/3)]
 case '26-2':return ['{{t935}} — '+(a+b)+'. {{t936}} — '+((a?1:0)+b)+'. {{t937}}.',ratio('F1 {{t938}}',a?2/(2+b):0)]
 case '27-0':case '27-1':return ['{{t939}} '+a+' × '+b+' = '+(a*b)+' {{t940}}.', ['{{t941}}',a*b]]
 case '27-2':return [!a&&!b?'{{t942}}.':b?'{{t943}}.':'{{t944}}.',...(a+b?[ratio('{{t945}}',a/(a+b))]:[])]
 case '28-0':return ['{{t946}} '+num(a*b/1000,3)+' {{t947}}.',ratio('{{t948}}',a*b/30000)]
 case '28-1':return [a<=b?'{{t949}}.':'{{t950}} '+(a-b)+' {{t951}}.',ratio('{{t952}}',a/b)]
 case '28-2':{let n=a>=12?1+Math.floor((a-12)/b):0;return ['{{t953}} — '+n+'. {{t954}} — '+(a-n*b)+'. {{t955}}.',...(a?[ratio('{{t956}}',n*b/a)]:[])]}
 case '29-0':return ['{{t957}} — '+num(a/b,3)+' {{t958}} '+num(7*a/b,2)+' {{t959}}.',ratio('{{t960}}',a/b)]
 case '29-1':return ['{{t961}}.',ratio('{{t962}}',a/20),ratio('{{t963}}',b/20)]
 case '29-2':return ['{{t964}} '+num(100/a,2)+' {{t965}}. '+(b/a>.05?'{{t966}}.':'{{t967}}.'),ratio('{{t968}}',b/a)]
 case '30-0':return ['{{t969}} — '+(a-b)+'. {{t970}}.',ratio('{{t971}}',1-b/a)]
 case '30-1':return ['{{t972}} — '+num(2.5+.02*a,2)+' {{t973}} '+num(2.3+.02*b,2)+'. {{t974}} — '+num(2.3+.02*a,2)+'.',ratio('{{t975}}',(2.5+.02*a)/5),ratio('{{t976}}',(2.3+.02*b)/5)]
 case '30-2':return [a<=8&&b<=2?'{{t977}}.':'{{t978}} ≤ 8 {{t979}} ≤ 2 {{t980}}.',ratio('{{t981}}',b/20)]
 case '31-0':return ['{{t982}} — '+(a+b+8)+' {{t983}} '+num(a/2)+' {{t984}} — '+num(b/2)+' {{t985}}.',ratio('{{t986}}',a/(a+b+8)),ratio('{{t987}}',b/(a+b+8))]
 case '31-1':return ['{{t988}}, −2, 4, '+a+', −'+b+'. {{t989}} '+num((10+a-b)/5,2)+' {{t990}}.',ratio('{{t991}}',(2+Number(a>0))/5)]
 case '31-2':{let v=8*a*b/100,c=600+a;return ['{{t992}} — '+num(v)+', {{t993}} — '+c+'. {{t994}} — '+num(v-c)+'. ROI = '+pct((v-c)/c)+'.',ratio('{{t995}}',v/c)]}
 }
}


function contractLab(id){
 const configs={
 '19-0':['{"job":"tests","minutes":12}',x=>Object.keys(x).some(k=>!['job','minutes'].includes(k))?'{{t996}}':!['tests','lint'].includes(x.job)?'job {{t997}}':!Number.isInteger(x.minutes)?'minutes {{t998}}':x.minutes<1||x.minutes>60?'{{t999}}':x.minutes*60+' {{t1000}} ✓'],
 '20-0':['{"service":"billing","urgent":true}',x=>!['billing','search'].includes(x.service)?'{{t1001}}':typeof x.urgent!=='boolean'?'urgent {{t1002}}':'{{t1003}} ✓'],
 '24-1':['{"team":"pay"}',x=>Object.keys(x).length!==1||!Object.hasOwn(x,'team')?'{{t1004}}':x.team!=='pay'?'{{t1005}}':'{{t1006}} ✓'],
 '27-2':['{"queue":"{{t1007}}"}',x=>x.queue==='{{t1008}}'&&Object.keys(x).length===1?'{{t1009}} ✓':'{{t1010}}']
 }
 if(!configs[id])return
 const [initial,check]=configs[id]
 $('#lab .demo').insertAdjacentHTML('beforeend',`<div class="try"><label for="payload">{{t1011}}</label><textarea rows="3" maxlength="700" id="payload"></textarea><div id="verdict" aria-live="polite"></div><small>{{t1012}}.</small></div>`)
 const el=$('#payload'),res=$('#verdict')
 el.value=initial
 function update(){
 let msg
 try{let x=JSON.parse(el.value);msg=x&&typeof x==='object'&&!Array.isArray(x)?check(x):'{{t1013}}'}catch{msg='{{t1014}}'}
 res.className=msg.includes('✓')?'good':'bad';res.textContent=msg
 }
 el.oninput=update;update()
}
function revisit(id){
 if(!['16-2','22-2'].includes(id))return
 const graph=id==='16-2'
 let worker=true,decision=null,finished=false,log=[]
 const title=graph?'{{t1015}}':'patch-42 · {{t1016}}'
 $('#lab .demo').insertAdjacentHTML('beforeend',`<div class="try"><b>${title}</b><div id="events" aria-live="polite"></div><div class="switches"><button class="secondary" id="yes">{{t1017}}</button><button class="secondary" id="no">{{t1018}}</button><button class="secondary" id="pause"></button></div><small>${graph?'{{t1019}}':'{{t1020}}.'}</small></div>`)
 function draw(msg){
 log.push(msg)
 $('#events').innerHTML=log.map((s,i)=>`<div class="strip">${i+1} · ${s}</div>`).join('')
 $('#yes').disabled=$('#no').disabled=decision!==null||finished
 $('#pause').disabled=finished
 $('#pause').textContent=graph?'{{t1021}}':worker?'{{t1022}}':'{{t1023}}'
 }
 function finish(){
 finished=true
 draw(decision?'{{t1024}}.':'{{t1025}}.')
 }
 function decide(v){decision=v;if(worker)finish();else draw('{{t1026}}.')}
 $('#yes').onclick=()=>decide(true);$('#no').onclick=()=>decide(false)
 $('#pause').onclick=()=>{
 if(graph){finished=true;return draw('{{t1027}}.')}
 worker=!worker
 if(worker&&decision!==null)return finish()
 draw(worker?'{{t1028}}.':'{{t1029}}.')
 }
 draw(graph?'interrupt {{t1030}}.':'Worker {{t1031}}.')
}
function promptBench(id){
 if(!['27-0','27-1','25-0','23-1'].includes(id))return
 const el=$('#lab .demo')
 const search=id==='23-1',tag=id==='25-0'
 el.insertAdjacentHTML('beforeend',`<div class="try"><label for="trytext">${tag?'{{t1032}}':search?'{{t1033}}':'{{t1034}}'}</label><input id="trytext" class="field" maxlength="140"><div id="judgement" aria-live="polite"></div></div>`)
 const t=$('#trytext')
 t.value=search?'{{t1035}}':tag?'{{t1036}}':'{{t1037}}'
 function evaluateInput(){
 let text=t.value,html
 if(tag){
 let v=text.trim().toLowerCase()
 html=`<div class="strip">{{t1038}} → ${v==='{{t1039}}'?'✓':'×'}<br>{{t1040}} → ${v.includes('{{t1041}}')?'✓':'×'}</div><small>{{t1042}}.</small>`
 }else if(search){
 const terms=['{{t1043}}','{{t1044}}','{{t1045}}'],words=text.toLowerCase().split(/\s+/),v=terms.map(t=>Number(words.includes(t)))
 const ranking=[['A',[1,1,0]],['B',[0,0,1]],['C',[1,0,0]]].map(([n,y])=>[n,v.reduce((s,x,i)=>s+x*y[i],0)/(Math.hypot(...v)*Math.hypot(...y))]).sort((a,b)=>b[1]-a[1])
 html='{{t1046}} → ['+v.join(', ')+']'+(v.some(Boolean)?ranking.map(([n,x])=>`<div class="freq"><b>${n}</b><div class="track"><i style="width:${100*x}%"></i></div>${num(x,2)}</div>`).join(''):'<p>{{t1047}}.</p>')+'<small>{{t1048}}.</small>'
 }else{
 const result=text.includes('{{t1049}}')?'{{t1050}}':id==='27-0'?'{{t1051}}':'{{t1052}}'
 html=`<div class="strip">{{t1053}}: ${result}<br>{{t1054}} → ${result}</div><small>${id==='27-0'?'{{t1055}}.':'{{t1056}}.'}</small>`
 }
 $('#judgement').innerHTML=html
 }
 t.oninput=evaluateInput;evaluateInput()
}
