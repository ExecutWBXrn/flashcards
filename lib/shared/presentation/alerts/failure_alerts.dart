import 'package:flashcards/core/extensions/app_colors_extension.dart';
import 'package:flashcards/shared/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Failure alert dialog.
class FailureAlert extends ConsumerWidget {
  /// Constructor.
  const FailureAlert({required this.error, this.stackTrace, super.key});

  /// error
  final Object error;

  /// stackTrace
  final StackTrace? stackTrace;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(talkerProvider).error(error, stackTrace);

    return AlertDialog(
      icon: Icon(Icons.error, color: context.colors.error, size: 40),
      title: const Text('Error occurred'),
      content: Text(error.toString(), textAlign: TextAlign.center),
    );
  }
}
