import 'dart:io';
import 'package:vector_graphics_compiler/vector_graphics_compiler.dart';

void main() async {
  print('start compile');

  final inputDir = Directory('assets/svg');
  final outputDir = Directory('assets/vec');

  if (!inputDir.existsSync()) {
    print('folder assets/svg not exist!');
    return;
  }

  if (!outputDir.existsSync()) {
    print('folder assets/vec not exist! start creating one');
    outputDir.createSync(recursive: true);
  }

  final files = inputDir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.svg'));

  print('Files to convert: ${files.length}');

  for (final file in files) {
    final relativePath = file.path.substring(inputDir.path.length);
    final vecRelativePath = relativePath.replaceAll(RegExp(r'\.svg$'), '.vec');

    final outputPath = '${outputDir.path}$vecRelativePath';
    final outputFile = File(outputPath);

    if (!outputFile.parent.existsSync()) {
      outputFile.parent.createSync(recursive: true);
    }

    final xml = await file.readAsString();
    final bytes = encodeSvg(
      xml: xml,
      debugName: file.path,
      enableMaskingOptimizer: false,
      enableClippingOptimizer: false,
      enableOverdrawOptimizer: false,
    );

    await outputFile.writeAsBytes(bytes);
    print('${file.path} -> $outputPath');
  }

  print('finish converting!');
}