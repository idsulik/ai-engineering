const flows={
4:['{{t702}}',[['{{t703}}','{{t704}}.'],['{{t705}}','{{t706}}.'],['{{t707}}','{{t708}}.'],['{{t709}}','{{t710}}.']]],
8:['{{t711}}',[['{{t712}}','{{t713}} > {{t714}} ≥.'],['{{t81}}','{{t715}}.'],['{{t716}}','{{t717}}.'],['{{t718}}','{{t719}}.'],['{{t720}}','{{t721}}.']]],
11:['{{t722}}',[['{{t723}}','{{t724}}.'],['{{t725}}','{{t726}}.'],['{{t727}}','{{t728}}.'],['{{t729}}','{{t730}}.']]],
14:['{{t731}}',[['{{t732}}','{{t733}}.'],['{{t81}}','{{t734}}.'],['{{t735}}','{{t736}}.'],['{{t737}}','{{t738}}.']]],
15:['{{t739}}',[['{{t740}}','{{t741}}.'],['{{t742}}','{{t743}}.'],['{{t744}}','{{t745}}.'],['{{t746}}','{{t747}}.']]]
}
const schedule=[
['1–2','{{t748}}',[1,2],'{{t749}}.'],
['3–4','{{t750}}',[2,3],'{{t751}}.'],
['5–6','{{t752}}',[4,5],'{{t753}}.'],
['7–8','{{t754}}',[6],'{{t755}}.'],
['9–11','{{t756}}',[7,9],'{{t757}}.'],
['12–14','{{t758}}',[8,4],'{{t759}}.'],
['15–16','{{t760}}',[11],'{{t761}}.'],
['17–18','{{t762}}',[10,13,14],'{{t763}}.'],
['19–20','{{t764}}',[12,15],'{{t765}}.'],
['21–24','{{t766}}',[15,7],'{{t767}}.']]
const briefs=[
['{{t768}}',[1,2,3],'{{t769}}.',['{{t770}}.','{{t771}}.','{{t772}}.']],
['MCP-{{t773}}',[5,11],'{{t774}}.',['{{t775}}.','{{t776}}.','{{t777}}.']],
['{{t778}}',[6,8],'{{t779}}.',['{{t780}}.','{{t781}}.','{{t782}}.']],
['{{t783}}',[3,4,8,11],'{{t784}}.',['{{t785}}.','{{t786}}.','{{t787}}.']],
['{{t788}}',[7,9,10],'{{t789}}.',['{{t790}}.','{{t791}}.','{{t792}}.','{{t793}}.']],
['{{t794}}',[9,12,15],'{{t795}}.',['{{t796}}.','{{t797}}.','{{t798}}.']]]
const refs=cs=>`<div class="row">${cs.map(c=>`<button class="blue" onclick="go('${(chapters[c].find(l=>!state.done[l.id])||chapters[c][0]).id}')">${names[c]} ↗</button>`).join('')}</div>`
function planPage(){
article.innerHTML=`<div class="cap">24 {{t799}}</div><h1>{{t32}}</h1><p class="lead">{{t800}}.</p><div class="bridge"><strong>{{t832}}</strong><p>{{t833}}</p><button class="blue" onclick="go('frameworks')">{{t834}} →</button></div>`+schedule.map(([w,s,c,t])=>`<section class="box"><div class="cap blue">{{t801}} ${w}</div><h2 style="margin-top:10px">${s}</h2><p>${t}</p>${refs(c)}</section>`).join('')+'<button class="primary" onclick="go(\'projects\')">{{t802}} →</button>'
}
function projectsPage(){
article.innerHTML=`<div class="cap">6 {{t803}}</div><h1>{{t31}}</h1><p class="lead">{{t804}}.</p><button class="secondary" onclick="go('frameworks')">{{t835}} →</button>`+briefs.map(([title,c,intro,steps],i)=>`<section class="box"><div class="cap blue">{{t805}} ${pad(i+1)}</div><h2 style="margin-top:10px">${title}</h2><p>${intro}</p>${refs(c)}${steps.map((s,j)=>`<label style="display:flex;align-items:baseline;gap:12px;margin:17px 0"><input type="checkbox" ${state.projects[i+'-'+j]?'checked':''} onchange="state.projects['${i}-${j}']=this.checked;save()">${s}</label>`).join('')}${editor('project'+i)}</section>`).join('')+`<h2>{{t806}}</h2><p>{{t807}}.</p><div id="lab"></div><h3>{{t808}}</h3><p>{{t809}}.</p><p>{{t810}}.</p><p>{{t811}}</p>${editor('capstone')}`
restartMap()}
function restartMap(){clearTimeout(timeout);walk('{{t812}}',[['IDE, CLI {{t813}}','IDE {{t814}}.'],['{{t815}}','{{t816}}.'],['{{t817}}','{{t818}}.'],['{{t819}}','{{t820}}.'],['MCP {{t821}}','{{t822}}.'],['{{t823}}','{{t824}}.'],['{{t825}}','{{t826}}.']])
}
