import 'package:flashcards/features/home/presentation/controllers/deck_controller.dart';
import 'package:flashcards/features/home/presentation/controllers/flashcard_controller.dart';
import 'package:flashcards/features/home/presentation/notifiers/deck_move_notifier.dart';
import 'package:flashcards/features/home/presentation/notifiers/selected_deck_notifier.dart';
import 'package:flashcards/features/home/presentation/notifiers/selected_flashcard_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/alerts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Folder picker that gives to user folders.
class FolderPickerBottomSheet extends ConsumerWidget {
  /// Constructor of [FolderPickerBottomSheet].
  const FolderPickerBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckMoveAsync = ref.watch(deckMoveNotifierProvider);
    final deckMoveNotifier = ref.read(deckMoveNotifierProvider.notifier);

    final selectedDecks = ref.watch(selectedDeckNotifierProvider);
    final selectedDeckNotifier = ref.read(
      selectedDeckNotifierProvider.notifier,
    );

    final selectedFlashcards = ref.watch(selectedFlashcardNotifierProvider);
    final selectedFlashcardsNotifier = ref.read(
      selectedFlashcardNotifierProvider,
    );

    final deckControllerNotifier = ref.read(
      deckControllerNotifierProvider.notifier,
    );
    final flashcardControllerNotifier = ref.read(
      flashcardControllerNotifierProvider.notifier,
    );

    return deckMoveAsync.map(
      data: (data) {
        final decks = data.value;
        final currentDecks = decks.currentDecks;

        final isThereRooting = decks.previousDecks != null;

        final extraCurrentDecks = isThereRooting
            ? [
                DeckEntity(
                  id: '',
                  title: '',
                  userId: '',
                  updatedAt: DateTime.now(),
                  createdAt: DateTime.now(),
                ),
                ...currentDecks,
              ]
            : currentDecks;

        return ListView.builder(
          itemCount: extraCurrentDecks.length,
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () {
                if (isThereRooting && (index == 0)) {
                  deckMoveNotifier.moveBack();
                } else {
                  deckMoveNotifier.fetchDeckByParentId(
                    extraCurrentDecks[index],
                  );
                }
              },
              title: isThereRooting && (index == 0)
                  ? const Text('..')
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(extraCurrentDecks[index].title),
                        IconButton(
                          onPressed: () {
                            deckControllerNotifier.moveDecks(
                              extraCurrentDecks[index],
                              selectedDecks,
                            );
                            flashcardControllerNotifier.moveCard(
                              selectedFlashcards,
                              extraCurrentDecks[index].id,
                            );
                            selectedDeckNotifier.clear();
                            selectedFlashcardsNotifier.clear();
                            context.pop();
                          },
                          icon: const Icon(Icons.drive_file_move),
                        ),
                      ],
                    ),
            );
          },
        );
      },
      error: (error) => FailureAlert(error: error),
      loading: (loading) => const LoadingAlert(),
    );
  }
}
