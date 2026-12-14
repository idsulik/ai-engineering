import assert from 'node:assert/strict'
import { generateText, tool, stepCountIs } from 'ai'
import { MockLanguageModelV4 } from 'ai/test'
import { z } from 'zod'

const tools = {
  status: tool({
    description: 'Прочитать состояние сервиса',
    inputSchema: z.object({ service: z.enum(['billing', 'search']) }),
    execute: async ({ service }) => ({
      service, state: service === 'billing' ? 'down' : 'ok'
    })
  })
}

const model = new MockLanguageModelV4({
  doGenerate: async ({ prompt }) => {
    const last = prompt.at(-1)
    const hasResult = last.role === 'tool'
    const state = hasResult ? last.content[0].output.value.state : null
    const part = hasResult
      ? { type: 'text', text: 'Статус платежей: ' + state }
      : { type: 'tool-call', toolCallId: 'inv-1', toolName: 'status',
          input: JSON.stringify({ service: 'billing' }) }
    return {
      content: [part], warnings: [],
      finishReason: { unified: hasResult ? 'stop' : 'tool-calls' },
      usage: { inputTokens: { total: 20 }, outputTokens: { total: 9 } }
    }
  }
})

const report = await generateText({
  model, tools, maxRetries: 0, stopWhen: stepCountIs(2),
  prompt: 'Проверь платежи через status и укажи их состояние.'
})
for (const step of report.steps) {
  console.log(step.finishReason, step.toolCalls.length, step.toolResults.length)
}
console.log(report.text)
assert.equal(report.steps.length, 2)
assert.equal(report.steps[0].toolResults[0].output.state, 'down')
assert.equal(report.text, 'Статус платежей: down')
