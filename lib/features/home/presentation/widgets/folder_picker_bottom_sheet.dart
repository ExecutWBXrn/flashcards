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
    final deckMoveAsync = ref.watch(deckMoveProvider);
    final deckMoveNotifier = ref.read(deckMoveProvider.notifier);

    final selectedDecks = ref.watch(selectedDeckProvider);
    final selectedDeckNotifier = ref.read(
      selectedDeckProvider.notifier,
    );

    final selectedFlashcards = ref.watch(selectedFlashcardProvider);
    final selectedFlashcardsNotifier = ref.read(
      selectedFlashcardProvider,
    );

    final deckControllerNotifier = ref.read(
      deckControllerProvider.notifier,
    );
    final flashcardControllerNotifier = ref.read(
      flashcardControllerProvider.notifier,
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
              onTap: () async {
                if (isThereRooting && (index == 0)) {
                  deckMoveNotifier.moveBack();
                } else {
                  await deckMoveNotifier.fetchDeckByParentId(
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
                          onPressed: () async {
                            await Future.wait([
                              deckControllerNotifier.moveDecks(
                                extraCurrentDecks[index],
                                selectedDecks,
                              ),
                              flashcardControllerNotifier.moveCard(
                                selectedFlashcards,
                                extraCurrentDecks[index],
                              )
                            ]);
                            selectedDeckNotifier.clear();
                            selectedFlashcardsNotifier.clear();
                            if(context.mounted){
                              context.pop();
                            }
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
