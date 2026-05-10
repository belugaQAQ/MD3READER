import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

import '../../models/ai_models.dart' as models;
import '../transformer.dart';

class Base64ImageToLocalFileTransformer implements OutputMessageTransformer {
  final bool enabled;
  final String? customOutputDir;

  Base64ImageToLocalFileTransformer({
    this.enabled = true,
    this.customOutputDir,
  });

  @override
  String get name => 'Base64ImageToLocalFile';

  @override
  int get priority => 20;

  @override
  bool get isEnabled => enabled;

  @override
  Future<models.UIMessage?> visualTransform(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _processImages(message);
  }

  @override
  Future<models.UIMessage> onGenerationFinish(
    models.UIMessage message,
    TransformerContext context,
  ) async {
    return _processImages(message);
  }

  Future<models.UIMessage> _processImages(models.UIMessage message) async {
    final newParts = <models.UIMessagePart>[];
    var modified = false;

    for (final part in message.parts) {
      if (part is models.ImagePart && part.base64 != null && part.base64!.isNotEmpty) {
        try {
          final localPath = await _saveBase64Image(part);

          newParts.add(
            models.UIMessagePart.image(
              url: localPath,
              mimeType: part.mimeType,
            ),
          );

          modified = true;
        } catch (e) {
          newParts.add(part);
        }
      } else {
        newParts.add(part);
      }
    }

    if (!modified) return message;

    return message.copyWith(parts: newParts);
  }

  Future<String> _saveBase64Image(models.ImagePart imagePart) async {
    final outputDir = await _getOutputDirectory();

    if (!await outputDir.exists()) {
      await outputDir.create(recursive: true);
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final extension = _getExtensionFromMimeType(imagePart.mimeType);
    final fileName = 'img_$timestamp$extension';
    final filePath = '${outputDir.path}/$fileName';

    final base64Data = imagePart.base64!;
    final cleanBase64 = base64Data.contains(',')
        ? base64Data.split(',').last
        : base64Data;

    final bytes = Uint8List.fromList(
      cleanBase64.codeUnits
          .map((c) => c > 255 ? c - 256 : c)
          .toList(),
    );

    final file = File(filePath);
    await file.writeAsBytes(bytes);

    return filePath;
  }

  Future<Directory> _getOutputDirectory() async {
    if (customOutputDir != null) {
      return Directory(customOutputDir!);
    }

    final tempDir = await getTemporaryDirectory();
    return Directory('${tempDir.path}/rikkahub_images');
  }

  String _getExtensionFromMimeType(String? mimeType) {
    if (mimeType == null) return '.png';

    const mimeMap = <String, String>{
      'image/png': '.png',
      'image/jpeg': '.jpg',
      'image/jpg': '.jpg',
      'image/gif': '.gif',
      'image/webp': '.webp',
      'image/bmp': '.bmp',
      'image/svg+xml': '.svg',
    };

    return mimeMap[mimeType.toLowerCase()] ?? '.png';
  }
}
