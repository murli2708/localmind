// Embeddings via EmbeddingGemma (308M, <200MB RAM).
//
// Matryoshka Representation Learning lets you truncate the 768-dim vector to
// 512 / 256 / 128 and trade a little recall for a lot of speed/storage.

class Embedder {
  /// Matryoshka output dimension (768, 512, 256, or 128).
  final int dim;

  const Embedder({this.dim = 768});

  /// Placeholder so the app wires up before the model is integrated.
  factory Embedder.placeholder() => const Embedder();

  /// Embed text into a `dim`-length vector.
  ///
  /// TODO (Phase 4): run EmbeddingGemma (LiteRT/ONNX/MLX), then truncate +
  /// L2-normalize to `dim`.
  Future<List<double>> embed(String text) async {
    throw UnimplementedError('TODO: run EmbeddingGemma and return a normalized vector');
  }
}
