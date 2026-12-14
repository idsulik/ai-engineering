from llama_index.core import Document
from llama_index.core.node_parser import TokenTextSplitter

manual = Document(
    id_="pay-v2", metadata={"team": "pay"},
    text="При отказе банка повтор запрещён При таймауте проверьте статус операции",
)

for overlap in [0, 2]:
    splitter = TokenTextSplitter(
        chunk_size=6, chunk_overlap=overlap,
        tokenizer=lambda text: text.split(),
    )
    print("Перекрытие", overlap)
    for i, part in enumerate(splitter.split_text(manual.text)):
        print(f"{manual.doc_id}#{i}", part)
