// ignore_for_file: always_put_control_body_on_new_line

import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class Compressor {
  static Future<Uint8List?> compressByte(Uint8List? file) async {
    if (file == null) return null;
    if (file.lengthInBytes > 200000) {
      final result = await FlutterImageCompress.compressWithList(
        file,
        quality: file.lengthInBytes > 4000000 ? 90 : 72,
      );
      return result;
    } else {
      return file;
    }
  }

  static Future<File> getFileFromAsset(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);

    final tempDir = await getTemporaryDirectory(); // Get a temp directory
    final tempFile = File(
      '${tempDir.path}/${assetPath.split('/').last}',
    ); // Create a temp file

    await tempFile.writeAsBytes(
      byteData.buffer.asUint8List(),
      flush: true,
    ); // Write bytes

    return tempFile;
  }

  static Future<XFile?> compressFile(String? asset) async {
    if (asset == null) return null;

    final file = await getFileFromAsset(asset);
    return compressImagePath(file.absolute.path);
  }

  static Future<XFile?> compressImagePath(String path) async {
    final lastIndex = path.lastIndexOf(RegExp(r'\.'));
    final split = path.substring(0, lastIndex);
    final extension = path.substring(lastIndex);
    final outPath = "${split}_compressed$extension";

    final result = await FlutterImageCompress.compressAndGetFile(
      path,
      outPath,
      quality: 70,
    );
    return result;
  }
}
