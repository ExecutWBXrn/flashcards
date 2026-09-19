import 'package:flashcards/features/home/presentation/controllers/deck_controller.dart';
import 'package:flashcards/features/home/presentation/controllers/flashcard_controller.dart';
import 'package:flashcards/features/home/presentation/notifiers/current_deck_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/domain/entities/flashcard_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Folder create dialog.
class FolderDialog extends HookConsumerWidget {
  /// Constructor of [FolderDialog].
  const FolderDialog({
    this.deckEntity,
    this.parentIds,
    this.parentId,
    super.key,
  });

  /// Editing deck.
  final DeckEntity? deckEntity;

  /// Parent id of deck.
  final String? parentId;

  /// Parent ids of deck.
  final Set<String>? parentIds;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deckControllerNotifier = ref.read(
      deckControllerNotifierProvider.notifier,
    );

    final currentDeckNotifier = ref.read(currentDeckNotifierProvider.notifier);

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final textName = useTextEditingController(text: deckEntity?.title);
    final textDescription = useTextEditingController(
      text: deckEntity?.description,
    );

    return AlertDialog(
      title: Text(
        deckEntity == null ? 'Create new folder' : '${deckEntity?.title}',
      ),
      content: const Text('Fill data below'),
      actions: [
        Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: textName,
                decoration: const InputDecoration(label: Text('*Folder name')),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Folder name must be filled';
                  } else if (val.trim().length > 30) {
                    return "Folder name can't be bigger than 30 symbols";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: textDescription,
                decoration: const InputDecoration(
                  label: Text('Description (optional)'),
                ),
                validator: (val) {
                  if ((val?.trim().length ?? 0) > 200) {
                    return "Description can't be bigger than 200 symbols";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState?.validate() ?? false) {
                  context.pop();
                  if (deckEntity == null) {
                    await deckControllerNotifier.createDeck(
                      textName.text.trim(),
                      textDescription.text.trim(),
                      parentId,
                      parentIds,
                    );
                  } else {
                    final newEntity = await deckControllerNotifier.updateDeck(
                      deckEntity!.copyWith(
                        title: textName.text.trim(),
                        description: textDescription.text.trim(),
                      ),
                    );
                    if (newEntity != null) {
                      currentDeckNotifier.changeDeck(newEntity);
                    }
                  }
                }
              },
              child: Text(deckEntity == null ? 'Create' : 'Edit'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Flash card create dialog.
class FlashcardDialog extends HookConsumerWidget {
  /// Constructor of [FlashcardDialog].
  const FlashcardDialog({
    required this.deck,
    super.key,
    this.cardToUpdate,
  });

  /// Deck id.
  final DeckEntity deck;

  /// Card to update.
  final CardEntity? cardToUpdate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flashcardNotifier = ref.read(
      flashcardControllerNotifierProvider.notifier,
    );

    final isCardCreating = cardToUpdate == null;

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final backTextController = useTextEditingController(
      text: isCardCreating ? '' : cardToUpdate!.back,
    );
    final frontTextController = useTextEditingController(
      text: isCardCreating ? '' : cardToUpdate!.front,
    );

    return AlertDialog(
      title: Text(
        cardToUpdate == null
            ? 'Create new flashcard'
            : '${cardToUpdate?.front} - ${cardToUpdate?.back}',
      ),
      content: const Text('Fill data below'),
      actions: [
        Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: backTextController,
                decoration: const InputDecoration(label: Text('En')),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Field must be filled.';
                  } else if (val.trim().length > 50) {
                    return "Field can't be longer than 50 symbols";
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: frontTextController,
                decoration: const InputDecoration(label: Text('Ua')),
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Field must be filled.';
                  } else if (val.trim().length > 50) {
                    return "Field can't be longer than 50 symbols";
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (formKey.currentState?.validate() ?? false) {
                  context.pop();
                  isCardCreating
                      ? await flashcardNotifier.createCard(
                          frontTextController.text.trim(),
                          backTextController.text.trim(),
                          deck,
                        )
                      : await flashcardNotifier.updateCard(
                          frontTextController.text.trim(),
                          backTextController.text.trim(),
                          cardToUpdate!,
                        );
                }
              },
              child: Text(isCardCreating ? 'Create' : 'Update'),
            ),
          ],
        ),
      ],
    );
  }
}
