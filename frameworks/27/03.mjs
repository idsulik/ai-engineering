process.env.PROMPTFOO_DISABLE_TELEMETRY = '1';
process.env.PROMPTFOO_DISABLE_UPDATE = '1';
process.env.PROMPTFOO_CONFIG_DIR = process.cwd() + '/.practice';
const {default: pf} = await import('promptfoo');

function valid(output) {
  try {
    const obj = JSON.parse(output);
    return obj.queue === 'оплата' && Object.keys(obj).length === 1;
  } catch { return false; }
}
const tests = ['{"queue":"оплата"}','{"label":"оплата"}','ошибка']
  .map(text=>({vars:{text},assert:[
    {type:'is-json'}, {type:'javascript',value:valid}
  ]}));
const echo = async text => ({output:text});
const run = await pf.evaluate({
  prompts:['{{text}}'],providers:[echo],tests,writeLatestResults:false
}, {cache:false,showProgressBar:false,maxConcurrency:1});
const blocked = run.results.length !== tests.length ||
                run.results.some(r=>!r.success);
console.log(run.results.map(r=>r.success),{blocked});
