<!doctype html>
<html lang="ru"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>AI {{t0}}</title>
<style>
*{box-sizing:border-box}
:root{--ink:#121e35;--muted:#586880;--line:#e1e6ef;--blue:#255fea;--soft:#eaf1ff;--paper:white;--gray:#f7f9fc;--panel:#f5f9ff;--grid:#d8e6fc;--side:clamp(290px,24vw,365px)}
body.dark{color-scheme:dark;--ink:#e7edf9;--muted:#a9bad1;--line:#303d54;--blue:#86adff;--soft:#20365a;--paper:#121b2a;--gray:#101725;--panel:#15233a;--grid:#253754}
body{margin:0;color:var(--ink);background:var(--paper);font:16px/1.62 -apple-system,BlinkMacSystemFont,"Segoe UI",Arial,sans-serif}
button,input,textarea,select{font:inherit;color:inherit;accent-color:var(--blue)}
button,a,summary{cursor:pointer}
button{border:none;background:none;padding:0;display:inline-flex;align-items:center;justify-content:center;gap:9px;line-height:1.35;text-align:left;font-size:14px;font-weight:500;transition:.18s}
button:hover,a,.blue,button.selected{color:var(--blue)}
svg{flex-shrink:0;vertical-align:middle}
header{height:72px;display:flex;align-items:center;padding:0 3vw 0 0;position:sticky;top:0;background:var(--paper);border-bottom:1px solid var(--line);z-index:5}
.brand{width:var(--side);padding-left:29px;justify-content:flex-start;font-size:21px;font-weight:720;letter-spacing:-.7px;gap:11px}
nav,.row{display:flex;align-items:center;gap:16px}
nav{height:100%;gap:30px;margin-left:3.3vw}
nav button{height:100%;font-weight:550;color:var(--muted);font-size:15px;position:relative}
nav .selected:after{content:'';position:absolute;bottom:0;height:3px;border-radius:4px;width:100%;background:var(--blue)}
.end{margin-left:auto}
.between{justify-content:space-between}
.icon{padding:8px;border-radius:8px}
.icon:hover{background:var(--soft)}
.tools{gap:9px}
.tools .search{border:1px solid var(--line);padding:7px 10px;border-radius:9px;color:var(--muted);margin-right:9px;background:var(--gray)}
kbd{font:12px system-ui;border:1px solid var(--line);background:var(--paper);border-radius:4px;padding:0 5px;margin-left:22px}
aside{position:fixed;top:72px;bottom:0;width:var(--side);border-right:1px solid var(--line);background:var(--gray);overflow:auto;padding:26px 17px 48px;scrollbar-width:thin;z-index:4}
.progress{padding:0 12px 25px;font-size:14px;font-weight:600}
.track{background:var(--line);height:6px;border-radius:10px;overflow:hidden;margin-top:12px}
.track i,.bar i{display:block;height:100%;background:var(--blue);border-radius:8px;transition:width .35s}
small,.small{font-size:13px;font-weight:400;color:var(--muted)}
.cap{font-size:11.5px;letter-spacing:1.45px;text-transform:uppercase;font-weight:680;color:var(--muted)}
aside .cap{margin:0 12px 12px;border-top:1px solid var(--line);padding-top:21px}
.chapter,.lesson{width:100%;justify-content:flex-start;gap:11px;padding:13px 11px;border-radius:9px;font-weight:570;font-size:14px}
.chapter span:first-child{font:13px ui-monospace,monospace;color:var(--muted)}
.chapter.selected{background:var(--soft)}
.chapter.selected span{color:var(--blue)}
.chapter:hover,.lesson:hover,.item:hover{background:var(--soft)}
.sub{margin:6px 0 9px 18px;position:relative}
.sub:before{content:'';position:absolute;left:0;top:20px;bottom:20px;border-left:1px solid var(--line)}
.lesson{position:relative;font-size:13.6px;line-height:1.42;padding:9px 7px 9px 17px;color:var(--muted);font-weight:440}
.lesson:before{position:absolute;content:'';width:8px;height:8px;border-radius:50%;border:1px solid #bec9d9;background:var(--gray);left:-4.5px}
.lesson.selected{color:var(--blue);font-weight:600}
.lesson.selected:before{background:var(--blue);border-color:var(--blue);box-shadow:0 0 0 3px var(--soft)}
.lesson.done:before{background:#10b689;border-color:#10b689}
main{margin-left:var(--side);padding:43px 5.4vw 120px}
article{max-width:890px;margin:auto}
.crumb{color:var(--muted);font-size:14px;gap:11px;flex-wrap:wrap}
.crumb b{color:var(--blue);font-weight:600}
h1,h2,h3{line-height:1.2;letter-spacing:-.035em;margin:0}
h1{font-size:clamp(33px,3.15vw,50px);margin:16px 0}
h2{font-size:27px;margin:36px 0 13px}
h3{font-size:20px;margin-bottom:12px}
p{margin:0 0 16px;white-space:pre-line;overflow-wrap:anywhere}
article>p,.box p{font-size:17px;line-height:1.72}
article p.lead{font-size:19px;color:var(--muted);line-height:1.55;margin-bottom:28px}
.lab,.box,details{border:1px solid var(--line);border-radius:16px;padding:24px;margin:25px 0}
.lab{background:var(--panel);border-color:var(--grid);overflow:hidden;padding:0}
.labtop,.controls{padding:17px 23px;font-size:14px;display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.labtop{font-weight:620;font-size:16px}
.labtop svg:first-child{color:var(--blue)}
.controls{border-top:1px solid var(--grid);background:var(--paper);gap:14px}
.controls input{min-width:65px;max-width:135px;width:16vw}
output{font-variant-numeric:tabular-nums;color:var(--blue);font-weight:600}
.scene{background:radial-gradient(var(--grid) .85px,transparent 1px) center/15px 15px;display:grid;grid-template-columns:31% 33% 36%;padding:10px 24px 28px;align-items:center;min-height:235px;text-align:center}
.scene>div{min-width:0}
.tokens{display:flex;gap:5px;flex-wrap:wrap;justify-content:center}
.token{padding:6px 9px;background:var(--paper);color:var(--blue);font-weight:560;font-size:15px;border:1px solid #b5cfff;box-shadow:0 3px 4px #385da40a;border-radius:7px;animation:pop .4s ease}
@keyframes pop{from{transform:translateY(-8px);opacity:0}}
.scene small{display:block;margin-bottom:14px;font-weight:550}
.bars{font-size:14px;line-height:2.2;text-align:left}
.bar{display:grid;grid-template-columns: minmax(52px,auto) 1fr 40px;align-items:center;gap:10px;font-variant-numeric:tabular-nums}
.bar span:last-child{text-align:right}
.bar div{height:9px;background:var(--grid);border-radius:6px}
.bar i{background:#90b6ff}
.bar:first-child i{background:#3169f5}
.bar:first-child{color:var(--blue);font-weight:650}
.primary,.secondary{padding:12px 18px;border-radius:9px;font-weight:580}
.primary{background:#265eef;color:white;box-shadow:0 2px 3px #0f31721a}
.primary:hover{background:#154cd1;color:white}
.secondary,.option,.item,textarea,input[type=search],select{border:1px solid var(--line);background:var(--paper);border-radius:9px;padding:12px}
.primary:disabled{opacity:.55;cursor:default}
pre{position:relative;font:14px/1.65 ui-monospace,monospace;background:#142039;color:#e3efff;padding:25px;border-radius:15px;overflow:auto}
code{font: .89em ui-monospace,monospace;background:var(--gray);border:1px solid var(--line);border-radius:5px;padding:1px 4px;overflow-wrap:anywhere}
textarea,input[type=search]{width:100%;resize:vertical;font-size:16px}
summary{font-weight:600}
details[open] summary{margin-bottom:13px}
details{margin:15px 0 0;padding:16px;background:var(--gray);border-radius:10px}
.option,.item{width:100%;justify-content:flex-start;margin:5px 0;font-size:16px;line-height:1.5;overflow-wrap:anywhere}
.option:hover{border-color:var(--blue)}
.option b{margin:0 6px;color:var(--muted)}
.good,.bad,.note{border-radius:10px;padding:14px;margin:12px 0;background:var(--soft)}
.good{background:#def7ee;color:#06674d}.bad{background:#ffede7;color:#9e3b13}
.next{display:flex;gap:10px;justify-content:space-between;flex-wrap:wrap;margin-top:26px}
dialog{background:var(--paper);color:var(--ink);width:min(650px,95vw);padding:24px;border:1px solid var(--line);border-radius:18px;max-height:80vh}
dialog::backdrop,#veil{background:#0d1c3e55;backdrop-filter:blur(3px)}
.item{display:block;padding:16px}
.item small{display:block;margin-bottom:4px}
#results{margin-top:14px}
.flow{display:flex;align-items:center;justify-content:center;flex-wrap:wrap;gap:10px;padding:20px 10px}
.flow .selected{background:var(--blue);color:var(--paper)}
.demo{padding:0 24px 12px}
.demo p{font-size:16px}
.mobile,#veil{display:none}
@media(max-width:1100px){nav{gap:18px;margin-left:12px}.search span,kbd{display:none}main{padding:30px 3.2vw 80px}.scene{padding:6px 14px 21px}.brand{width:270px}.tools{gap:3px}.bar{gap:5px}.controls{gap:9px}}
@media(max-width:900px){.mobile{display:inline-flex}aside{transform:translateX(-101%);transition:.2s}body.open aside{transform:none}body.open #veil{display:block;position:fixed;inset:0;z-index:3}main{margin:0;padding:25px 5vw 80px}header{padding:0 14px;height:62px}aside{top:62px}.brand{padding-left:6px;width:auto;font-size:18px}.tools .search{margin:0;background:none;border:0}nav{margin-left:24px}}
@media(max-width:730px){nav{position:absolute;top:56px;left:0;right:0;height:43px;justify-content:space-evenly;background:var(--paper);border-bottom:1px solid var(--line);margin:0;gap:0}nav button{font-size:13px}header{margin-bottom:42px;padding:0 7px;height:56px}aside{top:99px}.scene{grid-template-columns:1fr 1.15fr;padding:4px 16px 17px}.scene>div:last-child{grid-column:span 2}.scene small{margin:4px}.scene .bars{line-height:1.8}.labtop,.controls,.box,.demo{padding:14px}.controls .primary{order:3;width:100%}.controls input{flex:1}.crumb{font-size:12px;gap:6px}.brand{font-size:16px;gap:5px}.brand svg{width:27px}.tools .icon{padding:6px}h1{font-size:32px}h2{font-size:24px}article p.lead{font-size:17px}.row{flex-wrap:wrap}.tools{flex-wrap:nowrap}.labtop{font-size:14px}.token{font-size:13px;padding:5px}.bar{grid-template-columns:70px 1fr 40px}}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}
.arch{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;text-align:center;padding:0 12px 16px}
.arch .secondary{justify-content:center;text-align:center;padding:10px 4px;min-width:0;overflow-wrap:anywhere}
.arch .selected{background:var(--blue);color:var(--paper)}
.arch .full{grid-column:span 3;width:65%;margin:auto}
.arch small{grid-column:span 3;line-height:1.1}
@media(max-width:500px){.arch .secondary{font-size:12px}.arch{gap:4px}}
html{scroll-padding-top:105px}
#lab:focus,h2:focus,#practice:focus{outline:none}
.guide{display:flex;align-items:start;gap:18px;flex-wrap:wrap;margin:0 0 24px;padding-bottom:15px;border-bottom:1px solid var(--line);font-size:14px}
.guide details{margin:0;padding:0;border:none;background:none;flex:1;min-width:118px}
.guide summary{cursor:pointer;color:var(--muted)}
.guide button{min-height:23px}
.guide details button{display:block;color:var(--muted);padding:5px 0}
.guide details button:hover{color:var(--blue)}
.term{font:inherit;line-height:inherit;display:inline;color:inherit;text-decoration:underline dotted #7290c1;text-underline-offset:4px}
.term:hover{color:var(--blue)}
.definition{padding:18px 0 3px;border-bottom:1px solid var(--line)}
.definition p{margin:7px 0}
.example{background:#142039;border-radius:14px;margin:20px 0 26px;overflow:hidden}
.example>.row{padding:10px 20px;border-bottom:1px solid #ffffff20;background:#192944}
.example button,.example small{font-size:13px;color:#c3d6fd}
.example button:hover{color:white}
.example pre{margin:0;padding:19px;border-radius:0;tab-size:4}
.field{display:block;width:100%;margin:7px 0 9px;border:1px solid var(--grid);padding:10px 12px;border-radius:9px;background:var(--paper)}
.demo label{font-size:15px;font-weight:550}
.pairgrid{display:grid;grid-template-columns:1fr 1fr;gap:18px;margin:21px 0}
.pairgrid>div{min-width:0}
.pieces,.switches{display:flex;align-items:center;gap:5px;flex-wrap:wrap;margin:9px 0 14px}
.piece{min-width:28px;padding:3px 8px;text-align:center;border-radius:6px;border:1px solid var(--grid);background:var(--paper);overflow-wrap:anywhere;animation:pop .25s}
.piece.hot,.switches .selected{background:#265eef;color:#fff;border-color:#265eef}
.piece.hot+.piece.hot{margin-left:-4px}
.freq{display:grid;grid-template-columns:minmax(65px,auto) 1fr 25px;align-items:center;gap:10px;margin:7px 0;font-size:15px;overflow-wrap:anywhere}
.freq .track{margin:0;height:10px}
.testzone{margin-top:22px;border-top:1px solid var(--grid);padding-top:16px}
#grid{margin:16px auto;max-width:570px}
.heat{width:100%;display:grid;grid-template-columns:repeat(5,1fr);gap:4px;border:2px solid transparent;text-align:center;font-size:15px;padding:2px}
.heat span{border-radius:5px;padding:10px 1px}
.heat.active{border-color:var(--blue);border-radius:8px}
.heat:hover{color:inherit}
.strip{background:var(--paper);border:1px solid var(--line);border-radius:9px;margin:9px 0;padding:12px;line-height:1.55;overflow-wrap:anywhere;white-space:pre-line}
.strip small{margin-right:12px}
.strip.complete{border-color:#08ac88}
#chunks{max-height:320px;overflow-y:auto}
.timeline{display:grid;grid-template-columns:90px 1fr 43px;gap:6px;align-items:center;margin-bottom:12px}
.timeline span{background:var(--grid);border-radius:5px;height:20px;position:relative}
.timeline i{height:100%;position:absolute;background:var(--blue);border-radius:4px;animation:grow .35s ease-out;transform-origin:left}
.timeline:nth-child(2) i,.timeline:nth-child(3) i{background:#08af93}
.timeline b{font-size:14px;text-align:right}
@keyframes grow{from{transform:scaleX(0)}}
.checks{display:grid;gap:6px}
.checks label{background:var(--paper);border-radius:8px;display:flex;align-items:baseline;gap:10px;padding:11px;cursor:pointer}
.checks input{flex-shrink:0}
.controls .row{max-width:100%;flex-wrap:wrap;gap:9px}
.controls .row input{flex:1}
button:disabled{opacity:.5}
#pipeline .row{gap:5px}
#pipeline .good,#pipeline .bad{margin:4px 0;font-size:14px;padding:9px}
#lab p{line-height:1.59}
#lab .demo{overflow-wrap:anywhere}
h1,h2,.lesson,.item{overflow-wrap:anywhere}
@media(max-width:730px){html{scroll-padding-top:115px}.pairgrid{grid-template-columns:1fr;gap:6px}.guide{gap:9px}.guide button,.guide summary{font-size:13px}.heat{font-size:12px;gap:2px}.heat span{padding:9px 0}.timeline{grid-template-columns:76px 1fr 35px}.timeline small{font-size:12px}.example pre{font-size:13px;padding:13px}.switches button{padding:9px}.demo{padding-top:0}}
.result{margin:-16px 0 25px;padding:10px 15px;font-size:14px}
.result pre{white-space:pre-wrap;overflow-wrap:anywhere;max-height:360px;margin:0}

nav{gap:clamp(14px,2vw,30px);margin-left:2vw;white-space:nowrap}
.frameworkTitle{display:flex;width:calc(100% - 14px);border:1px solid var(--grid);background:var(--panel);color:var(--blue);border-radius:8px;justify-content:space-between;margin:0 7px 18px;font-weight:600;padding:11px 12px}
.library{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:18px;margin:20px 0}
.library section{padding:20px 21px;border-radius:16px;background:var(--paper);border:1px solid var(--line);display:flex;flex-direction:column}
.library section:hover{border-color:var(--blue)}
.library h3{margin:11px 0 6px}
.library h3 button{font-size:21px;font-weight:650;letter-spacing:-.4px}
.library h3 svg{color:var(--blue)}
.library section p{color:var(--muted);font-size:15px;line-height:1.55;margin-bottom:16px}
.library section>div:last-child{margin-top:auto;border-top:1px solid var(--line);padding-top:10px}
.mini{display:flex;justify-content:start;padding:7px 0;width:100%;line-height:1.4;align-items:baseline}
.mini span{font-size:13px;font-weight:600;color:var(--blue);text-align:center;min-width:22px;border-radius:5px;background:var(--soft)}
.shelfTabs,.fileline,#trail{display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.fileline{justify-content:space-between;margin-bottom:18px}
.shelfTabs button{padding:9px 13px;font-size:13px}
.quick{padding:15px 20px}
.quick p{margin:12px 0}
.bridge{margin-top:24px;padding:18px;border-radius:12px;background:var(--panel)}
.bridge .row{flex-wrap:wrap;margin-top:8px}
.try{border-top:1px solid var(--grid);padding-top:15px;margin-top:18px}
.try input{width:100%;display:block}
#trail{margin:13px 0}
#trail span{padding:8px 13px;animation:pop .25s backwards;border-radius:9px;border:1px solid var(--grid);background:var(--paper);max-width:100%;overflow-wrap:anywhere}
#trail span:last-child{background:var(--blue);color:var(--paper)}
.experiment{font-size:13px;font-weight:550;color:var(--muted);margin:0 0 10px}
.lab>.experiment{padding-left:24px}
.example>.row{flex-wrap:wrap;gap:10px}
@media(max-width:1180px){nav{gap:16px;margin-left:10px}.brand{width:245px}nav button{font-size:14px}.tools .search span,kbd{display:none}}
@media(max-width:990px){.brand{font-size:18px;width:auto;padding-left:9px}.library{grid-template-columns:1fr}nav{gap:13px}.tools .search{margin-right:0}}
@media(max-width:840px) and (min-width:731px){nav button{font-size:12px}.brand{font-size:16px}.tools button{padding:5px}.tools{gap:1px}nav{gap:9px}}
@media(max-width:730px){nav{margin:0;gap:0}nav button{font-size:clamp(10px,2.95vw,13px)}.shelfTabs button{padding:8px 10px}.library section{padding:16px}.brand{font-size:16px}.lab>.experiment{padding-left:14px}.example>.row{padding:11px}.example button{font-size:12px}}
@media(max-width:365px){.brand{font-size:14px;padding-left:0}.tools button,.tools .search{padding:5px}.tools{gap:1px}}

article>p:not(.lead),.readList,.box p{max-width:76ch;text-wrap:pretty}
article h2,article h1{text-wrap:balance}
.readList{font-size:17px;line-height:1.65;padding-inline-start:1.4em;margin:0 0 18px;overflow-wrap:anywhere}
.readList li{margin:.36em 0;padding-left:.2em}
.readList li::marker{color:var(--blue)}
article .readSub{margin:22px 0 8px}
.unitToken{white-space:nowrap;display:inline-block;font:500 .92em/1.45 ui-monospace,monospace;color:var(--blue);background:var(--soft);border-radius:.32em;padding:0 .24em}
article p.mergeRule{font-size:1.2em;margin:6px 0 14px;word-spacing:.13em}
article p code,.readList code{border:0;background:var(--gray);padding:2px 4px;box-decoration-break:clone;-webkit-box-decoration-break:clone}
@media(max-width:620px){article>p:not(.lead),.readList,.box p{font-size:16px;line-height:1.65}article p.mergeRule{font-size:18px}}

.stepRead{border-left:3px solid var(--blue);padding:10px 18px 14px;background:var(--panel);margin:18px 0 0;border-radius:0 10px 10px 0}
.stepRead>.row{flex-wrap:wrap;gap:6px}
.stepRead .row.end{gap:6px;margin-left:auto}
.stepRead button{padding:0;font-weight:600;width:34px;height:34px;border-radius:50%;background:var(--paper);border:1px solid var(--line);font-size:14px}
.stepRead button[aria-pressed=true]{background:var(--blue);color:var(--paper);border-color:transparent}
.stepRead button:hover{border-color:var(--blue)}
.stepText>small{display:block;color:var(--muted);margin:6px 0 2px}
.stepText>code{display:block;background:transparent;border:none;font-size:14px;line-height:1.55;padding:0;white-space:pre-wrap;color:var(--blue)}
.stepText p{line-height:1.65;margin:10px 0 0;max-width:76ch;text-wrap:pretty}
@media(max-width:500px){.stepRead{padding:12px}.stepRead strong{font-size:15px}.stepRead .row.end{gap:4px}}
</style>
<body><header></header><div id="veil" onclick="toggleMenu()"></div><aside></aside><main><article></article></main><dialog></dialog>
<script>
const chapters={},register=data=>Object.assign(chapters,data)
</script>
<!--DATA-->
</body></html>
