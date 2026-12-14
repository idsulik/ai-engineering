import assert from 'node:assert/strict'
import { streamText } from 'ai'
import { MockLanguageModelV4, simulateReadableStream } from 'ai/test'

async function preview(reason) {
  const chunks = [
    { type: 'text-start', id: 'm' },
    { type: 'text-delta', id: 'm', delta: 'Платежи: ' },
    { type: 'text-delta', id: 'm', delta: 'сбой' },
    { type: 'text-end', id: 'm' },
    { type: 'finish', finishReason: { unified: reason },
      usage: { inputTokens: { total: 10 }, outputTokens: { total: 5 } } }
  ]
  const model = new MockLanguageModelV4({
    doStream: async () => ({
      stream: simulateReadableStream({ chunks, chunkDelayInMs: 20 })
    })
  })
  const result = streamText({
    model, prompt: 'Кратко опиши сбой оплаты.', maxRetries: 0
  })
  let buffer = ''
  for await (const part of result.textStream) {
    buffer += part
    console.log('На экране:', buffer)
  }
  const status = await result.finishReason
  const draft = status === 'stop' && buffer.trim() ? buffer : null
  console.log(status, '→', draft ?? 'нужен повторный разбор')
  return draft
}

assert.equal(await preview('stop'), 'Платежи: сбой')
assert.equal(await preview('length'), null)
