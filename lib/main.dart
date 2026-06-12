// LocalMind — offline RAG chat (skeleton).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'rag/engine.dart';

void main() => runApp(const ProviderScope(child: LocalMindApp()));

class LocalMindApp extends StatelessWidget {
  const LocalMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LocalMind',
      theme: ThemeData.dark(useMaterial3: true),
      home: const ChatScreen(),
    );
  }
}

class ChatScreen extends ConsumerWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(engineProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('LocalMind')),
      body: Center(
        child: Text(
          'Engine state: ${state.phase.name}\n\n'
          'TODO: chat list + composer that calls engine.ask(query).',
        ),
        // TODO (Phase 4): render messages, stream tokens, show retrieved sources.
      ),
    );
  }
}
