import 'dart:io';
import 'package:path_provider/path_provider.dart';

class StoragePlatform {
  static Future<void> writeFile(
      String dir, String fileName, String content) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final targetDir = Directory('${docsDir.path}/$dir');
    if (!targetDir.existsSync()) {
      targetDir.createSync(recursive: true);
    }
    final file = File('${targetDir.path}/$fileName');
    await file.writeAsString(content);
  }

  static Future<String?> readFile(String dir, String fileName) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final file = File('${docsDir.path}/$dir/$fileName');
    if (!file.existsSync()) return null;
    return file.readAsString();
  }
}
