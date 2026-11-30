import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/features/home/presentation/controllers/deck_controller.dart';
import 'package:flashcards/features/home/presentation/controllers/states/deck_state.dart';
import 'package:flashcards/features/home/presentation/notifiers/deck_notifier.dart';
import 'package:flashcards/features/home/presentation/notifiers/selected_deck_notifier.dart';
import 'package:flashcards/features/home/presentation/widgets/dialog_widgets.dart';
import 'package:flashcards/features/home/presentation/widgets/folder_picker_bottom_sheet.dart';
import 'package:flashcards/features/home/presentation/widgets/more_actions_widget.dart';
import 'package:flashcards/features/home/presentation/widgets/redirect_widgets.dart';
import 'package:flashcards/shared/presentation/alerts/failure_alerts.dart';
import 'package:flashcards/shared/presentation/alerts/loading_alerts.dart';
import 'package:flashcards/shared/presentation/notifier/auth_notifier.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Home screen of an application.
class HomeScreen extends ConsumerWidget {
  /// Constructor.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;
    final userNotifier = ref.read(authProvider.notifier);

    final decksAsync = ref.watch(deckProvider(null));

    final deckControllerNotifier = ref.read(
      deckControllerProvider.notifier,
    );

    final selectedDecksNotifier = ref.read(
      selectedDeckProvider.notifier,
    );
    final selectedDecks = ref.watch(selectedDeckProvider);

    ref.listen(deckControllerProvider, (prev, next) async {
      if (prev is DeckLoading && next is! DeckLoading) {
        if (Navigator.of(context, rootNavigator: true).canPop()) {
          Navigator.of(context, rootNavigator: true).pop();
        }
      }
      if (next is DeckLoading) {
        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => LoadingAlert(loadingText: next.message),
        );
      }
      if (next is DeckError) {
        if(context.mounted){
          await showDialog<void>(
            context: context,
            builder: (context) =>
                FailureAlert(error: next.error, stackTrace: next.stackTrace),
          );
        }
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: userNotifier.signOut,
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: CircleAvatar(
              backgroundImage: NetworkImage(user?.photoURL ?? ''),
            ),
          ),
        ),
        title: Text(
          'MUARD',
          style: TextStyle(
            color: context.colors.primary,
            fontWeight: FontWeight.w900,
            fontSize: 26,
          ),
        ),
        centerTitle: true,
        actions: [
          if (selectedDecks.isNotEmpty) ...[
            MoreActionsWidget(
              onDelete: () async {
                await deckControllerNotifier.deleteDecks(selectedDecks);
                selectedDecksNotifier.clear();
              },
              onMove: () async {
                await showModalBottomSheet<FolderPickerBottomSheet>(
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
                  onTap: () async {
                    if (selectedDecks.isEmpty) {
                      await context.push('/folder/${deck.id}', extra: deck);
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
                  subtitle: Text('${deck.cardsCount} words'),
                  trailing: IconButton(
                    onPressed: () async {
                      await showDialog<AlertDialog>(
                        context: context,
                        builder: (context) =>
                            GameModeRedirectDialog(deck: deck),
                      );
                    },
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
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: IconButton(
        onPressed: () async {
          await showDialog<AlertDialog>(
            context: context,
            builder: (context) => const FolderDialog(),
          );
        },
        iconSize: 40,
        icon: const Icon(Icons.create_new_folder_outlined),
      ),
    );
  }
}
