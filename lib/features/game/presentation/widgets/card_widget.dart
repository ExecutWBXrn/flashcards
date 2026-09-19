import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CardWidget extends ConsumerWidget {
  const CardWidget({
    this.isBlur = false,
    this.flex = 1,
    required this.text,
    super.key,
  });

  final String text;
  final int flex;
  final bool isBlur;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Expanded(
      flex: flex,
      child: Container(
        clipBehavior: Clip.hardEdge,
        alignment: Alignment.center,
        margin: const EdgeInsets.all(5),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
          border: Border.all(color: Colors.white24, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Stack(
          children: [
            Text(text, style: const TextStyle(fontSize: 24)),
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
    );
  }
}
