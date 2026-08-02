import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import '../models/prototype_model.dart';

// Web 平台使用 localStorage
import 'storage_service_web.dart'
    if (dart.library.io) 'storage_service_io.dart';

class StorageService {
  static const String _fileName = 'current.json';
  static const String _dirName = 'mo_prototypes';

  /// 保存原型到本地
  static Future<void> save(PrototypeModel prototype) async {
    prototype.updatedAt = DateTime.now();
    final jsonStr =
        const JsonEncoder.withIndent('  ').convert(prototype.toJson());
    await StoragePlatform.writeFile(_dirName, _fileName, jsonStr);
  }

  /// 从本地加载原型
  static Future<PrototypeModel?> load() async {
    final jsonStr = await StoragePlatform.readFile(_dirName, _fileName);
    if (jsonStr == null) return null;
    try {
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      return PrototypeModel.fromJson(json);
    } catch (e) {
      debugPrint('加载原型失败: $e');
      return null;
    }
  }

  /// 导出原型 JSON 字符串（用于文件下载或分享）
  static String export(PrototypeModel prototype) {
    return const JsonEncoder.withIndent('  ').convert(prototype.toJson());
  }

  /// 从 JSON 字符串导入原型
  static PrototypeModel? importFromString(String jsonStr) {
    try {
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      return PrototypeModel.fromJson(json);
    } catch (e) {
      debugPrint('导入原型失败: $e');
      return null;
    }
  }

  /// 获取保存路径（仅桌面端有效）
  static Future<String?> getSavePath() async {
    if (kIsWeb) return null;
    try {
      final dir = await getApplicationDocumentsDirectory();
      return '${dir.path}/$_dirName/$_fileName';
    } catch (_) {
      return null;
    }
  }
}
