process.env.PROMPTFOO_DISABLE_TELEMETRY = '1';
process.env.PROMPTFOO_DISABLE_UPDATE = '1';
process.env.PROMPTFOO_CONFIG_DIR = process.cwd() + '/.practice';
const {default: pf} = await import('promptfoo');

const classify = async prompt => {
  console.log(prompt);
  return {output: prompt.includes('чек') ? 'оплата' : 'прочее'};
};
const run = await pf.evaluate({
  prompts: ['Метка для {{text}}'],
  providers: [classify],
  tests: [{vars:{text:'Нужен чек'},assert:[{type:'equals',value:'оплата'}]}],
  writeLatestResults: false
}, {cache:false,showProgressBar:false});
console.log('Проверка',run.results[0].success);
