import assert from 'node:assert/strict'
import { generateText, Output, NoObjectGeneratedError } from 'ai'
import { MockLanguageModelV4 } from 'ai/test'
import { z } from 'zod'

const ticket = z.object({
  service: z.enum(['billing', 'search']),
  urgent: z.boolean()
})

async function classify(example) {
  const model = new MockLanguageModelV4({
    doGenerate: {
      content: [{ type: 'text', text: JSON.stringify(example) }],
      finishReason: { unified: 'stop' },
      usage: { inputTokens: { total: 14 }, outputTokens: { total: 8 } },
      warnings: []
    }
  })
  const result = await generateText({
    model, maxRetries: 0,
    prompt: 'Все платежи отклонены. Определи сервис и срочность.',
    output: Output.object({ schema: ticket })
  })
  return result.output
}

const correct = await classify({ service: 'billing', urgent: true })
assert.equal(correct.service, 'billing')
console.log('Принято:', correct.service, correct.urgent)
await assert.rejects(
  () => classify({ service: 'billing', urgent: 'да' }),
  error => NoObjectGeneratedError.isInstance(error)
)
console.log('Отклонено: строка вместо логического значения')
