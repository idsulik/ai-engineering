from llama_index.core import VectorStoreIndex
from llama_index.core.embeddings import BaseEmbedding
from llama_index.core.schema import TextNode


class Words(BaseEmbedding):
    def _get_text_embedding(self, text):
        tokens = set(text.lower().split())
        return [float(w in tokens) for w in ("оплата", "повтор", "доставка")]

    def _get_query_embedding(self, query):
        return self._get_text_embedding(query)

    async def _aget_query_embedding(self, query):
        return self._get_query_embedding(query)


nodes = [
    TextNode(id_="A", text="Оплата повтор запрещён"),
    TextNode(id_="B", text="Доставка завтра"),
    TextNode(id_="C", text="Оплата картой"),
]
index = VectorStoreIndex(nodes, embed_model=Words())
search = index.as_retriever(similarity_top_k=2)
hits = search.retrieve("оплата повтор")
for item in hits:
    print(item.node.node_id, round(item.score, 3), item.node.text)
assert [item.node.node_id for item in hits] == ["A", "C"]
