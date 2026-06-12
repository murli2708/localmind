<p align="center"><img src="assets/banner.svg" alt="LocalMind — Phase 4 · The Memory · fully offline retrieval-augmented chat" width="100%"></p>

# LocalMind — fully offline retrieval-augmented chat

![Phase](https://img.shields.io/badge/Phase%204-The%20Memory-7C3AED)
![Status](https://img.shields.io/badge/status-scaffold%20%C2%B7%20building%20in%20public-orange)
![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Offline](https://img.shields.io/badge/network-0%20calls%20%C2%B7%20provably%20offline-success)
![License](https://img.shields.io/badge/license-MIT-green)

> Phase 4 · The Memory. *Ask questions about your own documents, on a plane, with no server in sight.*

> **Status — honest:** scaffold + engineering plan. The KPI targets are the contract;
> on-device numbers are reported honestly per device as the engine comes together.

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

## Key design decisions & tradeoffs

- **Offline is a guarantee, not a feature.** The data layer has *no* network dependency, and a test fails the build if any HTTP client is touched during the RAG flow. "Provably offline" only counts when it's enforced.
- **Matryoshka embedding dims as a knob.** EmbeddingGemma's MRL lets you trade recall for RAM/speed (768/512/256/128) *without* re-embedding — exposed as a setting, not hardcoded.
- **Contextual chunking over naive splits.** Prepend short doc/section context to each chunk before embedding; chunk boundaries are the #1 cause of failed retrieval.
- **Everything heavy runs off the UI isolate.** Embedding, vector search, and decode live on Rust/native workers; the model and index load once and stay resident so the UI never stalls.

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

## Where this fits

Part of the **[Edge AI Architect roadmap](https://github.com/murli2708/edge-ai-roadmap)** — a 6-month, 6-project build-in-public series.

**Phase 4 of 6** · ← prev **[ZeroCopyVision](https://github.com/murli2708/zerocopyvision)** · next → **[AgentCanvas](https://github.com/murli2708/agentcanvas)** (Phase 5 · agents + generative UI)

## License

MIT © Murli — see [LICENSE](LICENSE).
