import 'package:flashcards/freatures/home/presentation/controllers/deck_controller.dart';
import 'package:flashcards/freatures/home/presentation/notifiers/current_deck_notifier.dart';
import 'package:flashcards/freatures/home/presentation/notifiers/deck_notifier.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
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

    final deckNotifier = ref.read(deckNotifierProvider(parentId).notifier);

    final currentDeckNotifier = ref.read(currentDeckNotifierProvider.notifier);

    final formKey = useMemoized(GlobalKey<FormState>.new);
    final textName = useTextEditingController(text: deckEntity?.title);
    final textDescription = useTextEditingController(
      text: deckEntity?.description,
    );

    return AlertDialog(
      title: const Text('Create new folder'),
      content: const Text('Fill data below'),
      actions: [
        Form(
          key: formKey,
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
                    final entity = await deckControllerNotifier.createDeck(
                      textName.text.trim(),
                      textDescription.text.trim(),
                      parentId,
                      parentIds,
                    );
                    if (entity != null) {
                      deckNotifier.addDeck(entity);
                    }
                  } else {
                    final newEntity = await deckControllerNotifier.updateDeck(
                      deckEntity!.copyWith(
                        title: textName.text.trim(),
                        description: textDescription.text.trim(),
                      ),
                    );
                    if (newEntity != null) {
                      deckNotifier.updateDeck(newEntity);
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
class FlashcardDialog extends StatelessWidget {
  /// Constructor of [FlashcardDialog].
  const FlashcardDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create new flashcard'),
      content: const Text('Fill data below'),
      actions: [
        TextFormField(decoration: const InputDecoration(label: Text('En'))),
        TextFormField(decoration: const InputDecoration(label: Text('Ua'))),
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
              onPressed: () {
                //TODO(create): new flashcard creation logic
                context.pop();
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ],
    );
  }
}
