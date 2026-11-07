import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// [CardWidget].
class CardWidget extends ConsumerWidget {
  /// Constructor of [CardWidget].
  const CardWidget({
    required this.text,
    this.isBlur = false,
    this.flex = 1,
    super.key,
    this.color,
    this.onTap,
    this.isCorrect,
    this.correctWord,
  });

  /// Card word.
  final String text;

  /// Correct word.
  final String? correctWord;

  /// Flex of card / Weight.
  final int flex;

  /// Blurring card.
  final bool isBlur;

  /// Color of card.
  final Color? color;

  /// Affect on correct.
  final bool? isCorrect;

  /// On tap button
  final void Function()? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      flex: flex,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.hardEdge,
          alignment: Alignment.center,
          margin: const EdgeInsets.all(5),
          width: double.infinity,
          decoration: BoxDecoration(
            color: color ?? Colors.black,
            border: Border.all(
              color: isCorrect == null
                  ? Colors.white24
                  : isCorrect!
                  ? Colors.greenAccent
                  : Colors.red,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Stack(
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: correctWord == null
                      ? [
                          TextSpan(
                            text: text,
                            style: TextStyle(
                              fontSize: 24,
                              color: isCorrect == null
                                  ? Colors.white
                                  : isCorrect!
                                  ? Colors.greenAccent
                                  : Colors.red,
                            ),
                          ),
                        ]
                      : [
                          TextSpan(
                            text: text,
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.red,
                            ),
                          ),
                          TextSpan(
                            text: '\n$correctWord',
                            style: TextStyle(
                              fontSize: 24,
                              color: isCorrect == null
                                  ? Colors.white
                                  : isCorrect!
                                  ? Colors.greenAccent
                                  : Colors.red,
                            ),
                          ),
                        ],
                ),
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: isBlur ? 5 : 0,
                    sigmaY: isBlur ? 5 : 0,
                  ),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
