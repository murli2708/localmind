# LocalMind — fully offline retrieval-augmented chat

> Phase 4 starter. *Ask questions about your own documents, on a plane, with no server in sight.*

## Problem

Cloud RAG is easy. Offline RAG on a phone is the real test: you must ingest documents,
embed them, store vectors locally, retrieve the right chunks, and stream an answer from a
small language model — all on-device, with a few hundred MB of RAM.

## Constraints

- 100% offline after model download. No network calls at query time.
- Embeddings from **EmbeddingGemma** (308M, <200MB RAM; Matryoshka dims 768/512/256/128).
- Vector store via **sqlite-vec** (with an optional HNSW index for larger corpora).
- Answers **stream** token-by-token from a small on-device LLM.

## Architecture

```
 docs ─▶ ingestion ─▶ chunking ─▶ embeddings ─▶ sqlite-vec store
                                                      │
 query ─▶ embed ─▶ retrieve (top-k + Contextual Retrieval) ─▶ prompt ─▶ SLM ─▶ stream
```

State machine for one turn: `idle → retrieving → generating → done | error`.

## Quickstart

```bash
flutter pub get
flutter run
```

## KPI table

| Metric                  | Target                                             |
| ----------------------- | -------------------------------------------------- |
| Offline                 | Zero network calls at query time                   |
| Embedding RAM           | < 200 MB (EmbeddingGemma)                          |
| Retrieval quality       | Contextual Retrieval enabled (fewer failed lookups)|
| First token             | Streams; visible TTFT under a couple seconds       |
| Storage                 | sqlite-vec; survives app restart                   |

## Failure modes & what I'd change next

- **Chunk boundaries** wreck retrieval — use overlap + Contextual Retrieval (prepend a short
  doc/section context to each chunk before embedding).
- **MRL dim too small** → cheaper, but recall drops; expose dim (768/512/256/128) as a knob.
- **Cold model load** stalls the first query — warm the SLM during ingestion.

## License

MIT.
