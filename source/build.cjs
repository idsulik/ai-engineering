const fs=require('node:fs'),read=p=>fs.readFileSync(p,'utf8')
const lang=process.argv[2]||'ru'
if(!/^[a-z]{2}(-[A-Z]{2})?$/.test(lang)) throw Error('Language code')
const src='./locales/'+lang+'/',data=JSON.parse(read(src+'lessons.json')),dict=JSON.parse(read(src+'ui.json'))
function translate(file){
 return read(file+'.tpl').replace(/\{\{(t\d+)\}\}/g,(_,key)=>{
  const text=dict[key]
  if(typeof text!=='string')throw Error('Missing translation '+key)
  return text.replaceAll("'",'’').replaceAll('"','”')
 })
}
for(const lessons of Object.values(data))for(const l of lessons){
 if(!l.title||!l.options[l.answer]||new Set(l.options).size!==l.options.length||!l.blocks.length)throw Error(l.title)
}
const js=['extra.js','labs.js','frameworks.js','app.js'].map(translate).join('\n')
const page=translate('page.html').replace('lang="ru"','lang="'+lang+'"')
const script='const catalog='+JSON.stringify(JSON.parse(read(src+'catalog.json')))+';const glossary='+JSON.stringify(JSON.parse(read(src+'glossary.json')))+';register('+JSON.stringify(data)+');\n'+js
new Function('register','chapters',script)
fs.writeFileSync('AI-Engineering-'+lang+'.html',page.replace('<!--DATA-->',()=>'<script>\n'+script.replace(/<\/script/gi,'<\\/script')+'\n</script>'))
