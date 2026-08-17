import 'package:flashcards/freatures/home/presentation/widgets/dialog_widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// 2-nd and above layer of folders/flashcards.
class FolderScreen extends ConsumerWidget {
  /// Constructor of [FolderScreen].
  const FolderScreen({required this.folder, super.key});

  /// Route from top of root folder screens up to very present one.
  final String folder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final validatedFolder = folder.replaceAll('_', ' ');

    return Scaffold(
      appBar: AppBar(title: Text(validatedFolder), centerTitle: true,),
      body: SafeArea(child: ListView.builder(
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: 10,
      itemBuilder: (context, index) {

        final title = 'subfolder part $index';
        final path = title.replaceAll(' ', '_');

        return ListTile(
          onTap: () {
            context.push('/folder/$path');
          },
          title: Text(title),
          subtitle: const Text('20 words'),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow),
          ),
        );
      },
    ),),
      floatingActionButtonLocation: .centerFloat,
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
              builder: (context) => const FolderDialog(),
            );
          },
          iconSize: 40,
          icon: const Icon(Icons.create_new_folder_outlined),
        ),
      ],),
    );
  }

}
