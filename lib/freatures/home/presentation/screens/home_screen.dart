import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/freatures/home/presentation/widgets/dialog_widgets.dart';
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
    final user = ref.watch(authNotifierProvider).value;
    final userNotifier = ref.read(authNotifierProvider.notifier);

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
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 80),
          itemCount: 15,
          itemBuilder: (context, index) {

            final title = 'English C2 part $index';
            final path = title.replaceAll(' ', '_');

            return ListTile(
              onTap: () {
                context.push('/folder/$path');
              },
              title: Text(title),
              subtitle: const Text('200 words'),
              trailing: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow),
              ),
            );
          },
        ),
      ),
      floatingActionButtonLocation: .endFloat,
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
