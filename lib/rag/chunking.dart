// Document ingestion + chunking.
//
// Good chunks make or break retrieval. Overlap a little, and (Contextual Retrieval)
// prepend a short doc/section summary to each chunk before you embed it.

class Chunk {
  final String id;
  final String text;
  final String source;
  final int start;
  final int end;

  const Chunk({
    required this.id,
    required this.text,
    required this.source,
    required this.start,
    required this.end,
  });
}

class Chunker {
  final int targetTokens;
  final int overlapTokens;

  const Chunker({this.targetTokens = 400, this.overlapTokens = 64});

  /// Split a document into overlapping chunks.
  ///
  /// TODO (Phase 4):
  ///  - Split on semantic boundaries (headings/paragraphs), not raw character counts.
  ///  - Apply Contextual Retrieval: prepend a 1-2 sentence context per chunk.
  List<Chunk> chunk(String source, String text) {
    throw UnimplementedError('TODO: implement overlapping, context-aware chunking');
  }
}
