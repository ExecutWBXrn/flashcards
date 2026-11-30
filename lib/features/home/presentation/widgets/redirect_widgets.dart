import 'package:flashcards/features/game/domain/enum/game_mode_enum.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Game redirect main.
class GameModeRedirectDialog extends ConsumerWidget {
  /// Constructor of [GameModeRedirectDialog].
  const GameModeRedirectDialog({required this.deck, super.key});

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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await context.push(
                  '/game/initial',
                  extra: [deck, null, GameModeEnum.learning],
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.menu_book, size: 32, color: Colors.tealAccent),
                  Text('Learn', style: TextStyle(fontSize: 24)),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await showDialog<AlertDialog>(
                  context: context,
                  builder: (context) => _GameRedirectDialog(
                    deck: deck,
                    gameMode: GameModeEnum.repeating,
                  ),
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.repeat, size: 32, color: Colors.cyanAccent),
                  Text('Repeat', style: TextStyle(fontSize: 24)),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await showDialog<AlertDialog>(
                  context: context,
                  builder: (context) => _GameRedirectDialog(
                    deck: deck,
                    gameMode: GameModeEnum.studied,
                  ),
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.task_alt, size: 32, color: Colors.greenAccent),
                  Text('Studied', style: TextStyle(fontSize: 24)),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await showDialog<AlertDialog>(
                  context: context,
                  builder: (context) => _GameRedirectDialog(
                    deck: deck,
                    gameMode: GameModeEnum.problematic,
                  ),
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.warning_amber,
                    size: 32,
                    color: Colors.orangeAccent,
                  ),
                  Text('Problematic', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Game redirect.
class _GameRedirectDialog extends ConsumerWidget {
  /// Constructor of [_GameRedirectDialog].
  const _GameRedirectDialog({required this.gameMode, required this.deck});

  /// Deck that user working with.
  final DeckEntity deck;

  /// Game mode enum.
  final GameModeEnum gameMode;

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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await context.push(
                  '/game/connect',
                  extra: [deck, null, gameMode],
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.extension, size: 32, color: Colors.amberAccent),
                  Text('Connect', style: TextStyle(fontSize: 24)),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await context.push(
                  '/game/guess',
                  extra: [deck, null, gameMode],
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.question_mark, size: 32, color: Colors.pinkAccent),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await context.push(
                  '/game/recall',
                  extra: [deck, null, gameMode],
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(Icons.psychology, size: 32, color: Colors.purpleAccent),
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
              onTap: () async {
                if (context.mounted) {
                  context.pop();
                }
                await context.push(
                  '/game/write',
                  extra: [deck, null, gameMode],
                );
              },
              child: const Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.edit_note,
                    size: 32,
                    color: Colors.lightGreenAccent,
                  ),
                  Text('Write', style: TextStyle(fontSize: 24)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
