import 'package:flashcards/features/home/presentation/states/deck_action_state.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// More actions menu for decks and flashcards.
class MoreActionsWidget extends ConsumerWidget {
  /// Constructor of [MoreActionsWidget].
  const MoreActionsWidget({this.onMove, this.onDelete, super.key});

  /// On delete function.
  final void Function()? onDelete;
  /// On move function.
  final void Function()? onMove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<DeckAction>(
      icon: const Icon(Icons.more_vert),
      onSelected: (action) {
        if (action == const DeckAction.delete()) {
          onDelete?.call();
        } else if (action == const DeckAction.move()) {
          onMove?.call();
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem<DeckAction>(
          value: Move(),
          child: Row(
            spacing: 8,
            children: [
              Icon(Icons.drive_file_move),
              Text('Перемістити'),
            ],
          ),
        ),
        const PopupMenuItem<DeckAction>(
          value: Delete(),
          child: Row(
            spacing: 8,
            children: [
              Icon(Icons.delete_outline, color: Colors.red),
              Text('Видалити', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }


}
