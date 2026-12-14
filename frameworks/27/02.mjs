process.env.PROMPTFOO_DISABLE_TELEMETRY = '1';
process.env.PROMPTFOO_DISABLE_UPDATE = '1';
process.env.PROMPTFOO_CONFIG_DIR = process.cwd() + '/.practice';
const {default: pf} = await import('promptfoo');

const local = async prompt => {
  const tag = prompt.includes('чек') ? 'оплата' : 'доставка';
  return {output: prompt.startsWith('Только') ? tag : 'Ответ: '+tag};
};
const tests = [['Где чек','оплата'],['Где посылка','доставка']]
  .map(([text,value])=>({vars:{text},assert:[{type:'equals',value}]}));
const run = await pf.evaluate({
  prompts:['Объясни {{text}}','Только метка {{text}}'],
  providers:[local],tests,writeLatestResults:false
}, {cache:false,showProgressBar:false,maxConcurrency:1});
for (const r of run.results)
  console.log(r.promptIdx, r.testIdx, r.success);
