from tempfile import TemporaryDirectory

from llama_index.core import StorageContext, VectorStoreIndex, load_index_from_storage
from llama_index.core.embeddings import BaseEmbedding
from llama_index.core.schema import TextNode
from llama_index.core.vector_stores import MetadataFilter, MetadataFilters


class Words(BaseEmbedding):
    def _get_text_embedding(self, text):
        tokens = set(text.lower().split())
        scores = [float(w in tokens) for w in ("оплата", "повтор", "доставка")]
        return scores + [float(not any(scores))]

    def _get_query_embedding(self, query):
        return self._get_text_embedding(query)

    async def _aget_query_embedding(self, query):
        return self._get_query_embedding(query)


def lookup(index, version, question):
    filters = MetadataFilters(filters=[
        MetadataFilter(key="version", value=version)
    ])
    hits = index.as_retriever(
        similarity_top_k=1, filters=filters,
    ).retrieve(question)
    if not hits or hits[0].score < 0.8:
        return "Недостаточно данных"
    top = hits[0].node
    return f"[{top.node_id}] {top.text}"


nodes = [
    TextNode(id_="A", text="Оплата повтор разрешён", metadata={"version": "v1"}),
    TextNode(id_="B", text="Оплата повтор запрещён", metadata={"version": "v2"}),
    TextNode(id_="C", text="Доставка завтра", metadata={"version": "v2"}),
]
with TemporaryDirectory() as folder:
    index = VectorStoreIndex(nodes, embed_model=Words())
    index.storage_context.persist(persist_dir=folder)
    restored = load_index_from_storage(
        StorageContext.from_defaults(persist_dir=folder), embed_model=Words()
    )
    for v, q in [("v1", "оплата повтор"), ("v2", "оплата повтор"),
                 ("v2", "гарантия"), ("v3", "доставка")]:
        print(v, q, "→", lookup(restored, v, q))
