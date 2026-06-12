// Local vector store backed by sqlite-vec (HNSW optional for big corpora).
import 'chunking.dart';

class VectorStore {
  const VectorStore();

  /// Placeholder so the engine wires up before the DB is integrated.
  factory VectorStore.placeholder() => const VectorStore();

  /// Persist a chunk and its embedding.
  ///
  /// TODO (Phase 4): INSERT into a sqlite-vec virtual table (vec0).
  Future<void> upsert(Chunk chunk, List<double> embedding) async {
    throw UnimplementedError('TODO: insert into sqlite-vec');
  }

  /// Return the top-k most similar chunks to `query`.
  ///
  /// TODO (Phase 4): `SELECT ... ORDER BY distance LIMIT k` against sqlite-vec,
  /// or query an HNSW index for larger corpora.
  Future<List<Chunk>> search(List<double> query, {int topK = 5}) async {
    throw UnimplementedError('TODO: k-NN query against sqlite-vec');
  }
}
