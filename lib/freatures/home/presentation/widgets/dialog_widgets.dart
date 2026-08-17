import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Folder create dialog.
class FolderDialog extends StatelessWidget {
  /// Constructor of [FolderDialog].
  const FolderDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create new folder'),
      content: const Text('Fill data below'),
      actions: [
        TextFormField(
          decoration: const InputDecoration(
            label: Text('*Folder name'),
          ),
        ),
        TextFormField(
          decoration: const InputDecoration(
            label: Text('Description (optional)'),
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
              onPressed: () {
                //TODO(create): new folder creation logic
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

/// Folder create dialog.
class FlashcardDialog extends StatelessWidget {
  /// Constructor of [FlashcardDialog].
  const FlashcardDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create new flashcard'),
      content: const Text('Fill data below'),
      actions: [
        TextFormField(
          decoration: const InputDecoration(
            label: Text('En'),
          ),
        ),
        TextFormField(
          decoration: const InputDecoration(
            label: Text('Ua'),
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
              onPressed: () {
                //TODO(create): new folder creation logic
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
