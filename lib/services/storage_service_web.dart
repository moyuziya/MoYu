// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

class StoragePlatform {
  static Future<void> writeFile(
      String dir, String fileName, String content) async {
    html.window.localStorage['${dir}_$fileName'] = content;
  }

  static Future<String?> readFile(String dir, String fileName) async {
    return html.window.localStorage['${dir}_$fileName'];
  }
}
