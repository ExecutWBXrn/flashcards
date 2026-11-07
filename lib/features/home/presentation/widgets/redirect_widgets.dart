import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game redirect.
class GameRedirectDialog extends ConsumerWidget {
  /// Constructor of [GameRedirectDialog].
  const GameRedirectDialog({required this.deck, super.key});

  /// Deck that user working with.
  final DeckEntity deck;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 20,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white24),
            ),
            child: GestureDetector(
              onTap: () {
                if (context.mounted) {
                  context.pop();
                }
                context.push('/game/initial', extra: [deck]);
              },
              child: Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.play_circle,
                    size: 32,
                    color: context.colors.warning,
                  ),
                  const Text('Learn', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white24),
            ),
            child: GestureDetector(
              onTap: () {
                if (context.mounted) {
                  context.pop();
                }
                context.push('/game/connect', extra: [deck]);
              },
              child: Row(
                spacing: 10,
                children: [
                  Icon(Icons.repeat, size: 32, color: context.colors.error),
                  const Text('Connect', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white24),
            ),
            child: GestureDetector(
              onTap: () {
                if (context.mounted) {
                  context.pop();
                }
                context.push('/game/guess', extra: [deck]);
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.cloud, size: 32),
                  Text('Guess', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white24),
            ),
            child: GestureDetector(
              onTap: () {
                if (context.mounted) {
                  context.pop();
                }
                context.push('/game/recall', extra: [deck]);
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.foggy, size: 32, color: Colors.grey),
                  Text('Recall', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white24),
            ),
            child: GestureDetector(
              onTap: () {
                if (context.mounted) {
                  context.pop();
                }
                context.push('/game/write', extra: [deck]);
              },
              child: Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.book_online,
                    size: 32,
                    color: context.colors.primary,
                  ),
                  const Text('Write', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
