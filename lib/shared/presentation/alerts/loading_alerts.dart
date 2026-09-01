import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// Loading alert dialog.
class LoadingAlert extends StatelessWidget {
  /// Constructor.
  const LoadingAlert({this.loadingText, super.key});

  /// Title text of loading dialog.
  final String? loadingText;

  @override
  Widget build(BuildContext context) {
    return PopScope(canPop: false ,child: AlertDialog(
      backgroundColor: Colors.transparent,
      title: Text(loadingText ?? 'Loading...', textAlign: TextAlign.center),
      content: LottieBuilder(lottie: AssetLottie('assets/lottie/loading.json')),
    )) ;
  }
}
