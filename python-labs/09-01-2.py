# Как читать трассу агента
from opentelemetry import trace
from opentelemetry.sdk.trace import TracerProvider
from opentelemetry.sdk.trace.export import (
    ConsoleSpanExporter, SimpleSpanProcessor,
)

provider = TracerProvider()
provider.add_span_processor(SimpleSpanProcessor(ConsoleSpanExporter()))
trace.set_tracer_provider(provider)

# При уже настроенном провайдере OpenTelemetry
from opentelemetry import trace
tracer = trace.get_tracer("review")
with tracer.start_as_current_span("agent.run") as run:
    run.set_attribute("prompt.version", "v4")
    with tracer.start_as_current_span("tool.search") as span:
        span.set_attribute("result.count", 3)
