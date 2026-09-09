import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/features/home/presentation/controllers/deck_controller.dart';
import 'package:flashcards/features/home/presentation/controllers/states/deck_state.dart';
import 'package:flashcards/features/home/presentation/notifiers/current_deck_notifier.dart';
import 'package:flashcards/features/home/presentation/notifiers/deck_notifier.dart';
import 'package:flashcards/features/home/presentation/notifiers/selected_deck_notifier.dart';
import 'package:flashcards/features/home/presentation/widgets/dialog_widgets.dart';
import 'package:flashcards/features/home/presentation/widgets/folder_picker_bottom_sheet.dart';
import 'package:flashcards/features/home/presentation/widgets/more_actions_widget.dart';
import 'package:flashcards/shared/domain/entities/deck_entity.dart';
import 'package:flashcards/shared/presentation/alerts/alerts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// 2-nd and above layer of folders/flashcards.
class FolderScreen extends ConsumerWidget {
  /// Constructor of [FolderScreen].
  const FolderScreen({required this.deckEntity, required this.id, super.key});

  /// Route from top of root folder screens up to very present one.
  final String id;

  /// Top folder layer.
  final DeckEntity deckEntity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final decksAsync = ref.watch(deckNotifierProvider(id));

    final currentDeck = ref.watch(currentDeckNotifierProvider);
    final currentDeckNotifier = ref.read(currentDeckNotifierProvider.notifier);

    final deckControllerNotifier = ref.read(
      deckControllerNotifierProvider.notifier,
    );

    final selectedDecksNotifier = ref.read(
      selectedDeckNotifierProvider.notifier,
    );
    final selectedDecks = ref.watch(selectedDeckNotifierProvider);

    ref.listen(deckControllerNotifierProvider, (prev, next) async {
      if (prev is DeckLoading && next is! DeckLoading) {
        if (context.mounted) {
          Navigator.of(context, rootNavigator: true).pop();
        }
      }
      if (next is DeckLoading) {
        if (!context.mounted) return;
        await showDialog<AlertDialog>(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return LoadingAlert(loadingText: next.message);
          },
        );
      }
      if (next is DeckError) {
        if (!context.mounted) return;
        await showDialog<AlertDialog>(
          context: context,
          builder: (context) {
            return FailureAlert(error: next.error, stackTrace: next.stackTrace);
          },
        );
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(currentDeck?.title ?? deckEntity.title),
        centerTitle: true,
        actions: [
          if (selectedDecks.isEmpty) ...[
            IconButton(
              onPressed: () {
                currentDeckNotifier.changeDeck(currentDeck ?? deckEntity);
                showDialog<FolderDialog>(
                  context: context,
                  builder: (context) =>
                      FolderDialog(deckEntity: currentDeck ?? deckEntity),
                );
              },
              icon: const Icon(Icons.edit),
            ),
          ] else ...[
            MoreActionsWidget(
              onDelete: () {
                deckControllerNotifier.deleteDecks(selectedDecks);
                selectedDecksNotifier.clear();
              },
              onMove: () {
                showModalBottomSheet<FolderPickerBottomSheet>(
                  context: context,
                  builder: (context) {
                    return const FolderPickerBottomSheet();
                  },
                );
              },
            ),
          ],
        ],
      ),
      body: SafeArea(
        child: decksAsync.map(
          data: (decksData) {
            final decks = decksData.value;

            return ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: decks.length,
              itemBuilder: (context, index) {
                final deck = decks[index];
                final ids = selectedDecks.map((deck) => deck.id).toSet();

                final isSelected = ids.contains(deck.id);

                return ListTile(
                  onTap: () {
                    if (selectedDecks.isEmpty) {
                      context.push('/folder/${deck.id}', extra: deck);
                    } else {
                      if (isSelected) {
                        selectedDecksNotifier.unselectDeck(deck);
                      } else {
                        selectedDecksNotifier.selectDeck(deck);
                      }
                    }
                  },
                  onLongPress: () {
                    if (!isSelected) {
                      selectedDecksNotifier.selectDeck(deck);
                    }
                  },
                  selected: isSelected,
                  selectedTileColor: context.colors.primary.withValues(
                    alpha: 0.15,
                  ),
                  title: Text(deck.title),
                  subtitle: const Text('20 words'),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.play_arrow),
                  ),
                );
              },
            );
          },
          error: (error) => FailureAlert(error: error),
          loading: (loading) => const LoadingAlert(),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            onPressed: () async {
              await showDialog<AlertDialog>(
                context: context,
                builder: (context) => const FlashcardDialog(),
              );
            },
            iconSize: 40,
            icon: const Icon(Icons.language),
          ),
          const SizedBox(),
          IconButton(
            onPressed: () async {
              await showDialog<AlertDialog>(
                context: context,
                builder: (context) =>
                    FolderDialog(parentId: id, parentIds: deckEntity.parentIds),
              );
            },
            iconSize: 40,
            icon: const Icon(Icons.create_new_folder_outlined),
          ),
        ],
      ),
    );
  }
}
