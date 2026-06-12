// The RAG engine state machine: idle → retrieving → generating → done | error.
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'chunking.dart';
import 'embeddings.dart';
import 'vector_store.dart';

enum EnginePhase { idle, retrieving, generating, done, error }

class EngineState {
  final EnginePhase phase;
  final String answer;
  final List<Chunk> sources;
  final String? error;

  const EngineState({
    this.phase = EnginePhase.idle,
    this.answer = '',
    this.sources = const [],
    this.error,
  });

  EngineState copyWith({
    EnginePhase? phase,
    String? answer,
    List<Chunk>? sources,
    String? error,
  }) =>
      EngineState(
        phase: phase ?? this.phase,
        answer: answer ?? this.answer,
        sources: sources ?? this.sources,
        error: error ?? this.error,
      );
}

class EngineController extends StateNotifier<EngineState> {
  EngineController(this._embedder, this._store) : super(const EngineState());

  final Embedder _embedder;
  final VectorStore _store;

  /// One RAG turn. Streams tokens into `state.answer`.
  Future<void> ask(String query) async {
    try {
      state = state.copyWith(phase: EnginePhase.retrieving, answer: '', error: null);
      final qVec = await _embedder.embed(query);
      final hits = await _store.search(qVec, topK: 5);

      state = state.copyWith(phase: EnginePhase.generating, sources: hits);
      // TODO (Phase 4): build prompt from hits, stream tokens from the on-device SLM:
      //   await for (final tok in slm.generate(prompt)) {
      //     state = state.copyWith(answer: state.answer + tok);
      //   }

      state = state.copyWith(phase: EnginePhase.done);
    } catch (e) {
      state = state.copyWith(phase: EnginePhase.error, error: e.toString());
    }
  }
}

final engineProvider =
    StateNotifierProvider<EngineController, EngineState>((ref) {
  // TODO (Phase 4): construct real Embedder (EmbeddingGemma) + VectorStore (sqlite-vec).
  return EngineController(Embedder.placeholder(), VectorStore.placeholder());
});
