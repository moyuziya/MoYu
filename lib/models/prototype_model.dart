import 'package:uuid/uuid.dart';
import 'page_model.dart';
import 'ai_context_model.dart';

class PrototypeModel {
  String id;
  String name;
  String version;
  DateTime updatedAt;
  String description;
  late List<PageModel> pages;
  late String startPageId;
  AiContextModel aiContext;

  PrototypeModel({
    required this.id,
    this.name = '未命名原型',
    this.version = '2.0.0',
    DateTime? updatedAt,
    this.description = '',
    List<PageModel>? pages,
    String? startPageId,
    AiContextModel? aiContext,
  })  : updatedAt = updatedAt ?? DateTime.now(),
        aiContext = aiContext ?? AiContextModel() {
    if (pages != null && pages.isNotEmpty) {
      this.pages = pages;
      this.startPageId = startPageId ?? pages.first.id;
    } else {
      final firstPage =
          PageModel(id: const Uuid().v4(), name: '页面 1', order: 0);
      this.pages = [firstPage];
      this.startPageId = startPageId ?? firstPage.id;
    }
  }

  PageModel? get currentPage => pages.isEmpty
      ? null
      : pages.firstWhere((p) => p.id == startPageId, orElse: () => pages.first);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'version': version,
        'updatedAt': updatedAt.toIso8601String(),
        'description': description,
        'startPageId': startPageId,
        'pages': pages.map((p) => p.toJson()).toList(),
        'aiContext': aiContext.toJson(),
      };

  factory PrototypeModel.fromJson(Map<String, dynamic> json) {
    // 向后兼容旧版单页面格式（v1.x）
    if (json.containsKey('canvas') && json.containsKey('components')) {
      final page = PageModel(
        id: const Uuid().v4(),
        name: '页面 1',
        order: 0,
        canvas: json['canvas'] != null
            ? CanvasConfig.fromJson(json['canvas'] as Map<String, dynamic>)
            : CanvasConfig(),
        components: (json['components'] as List<dynamic>? ?? [])
            .map((e) => PageModel.parseComponent(e as Map<String, dynamic>))
            .whereType<dynamic>()
            .toList()
            .cast(),
      );
      return PrototypeModel(
        id: json['id'] as String? ?? const Uuid().v4(),
        name: json['name'] as String? ?? '未命名原型',
        version: '2.0.0',
        description: (json['metadata'] as Map<String, dynamic>?)?['description']
                as String? ??
            '',
        pages: [page],
      );
    }

    // 新版多页面格式（v2.x）
    final pageList = (json['pages'] as List<dynamic>? ?? [])
        .map((e) => PageModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return PrototypeModel(
      id: json['id'] as String? ?? const Uuid().v4(),
      name: json['name'] as String? ?? '未命名原型',
      version: json['version'] as String? ?? '2.0.0',
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'] as String) ?? DateTime.now()
          : DateTime.now(),
      description: json['description'] as String? ?? '',
      pages: pageList,
      startPageId: json['startPageId'] as String?,
      aiContext: json['aiContext'] != null
          ? AiContextModel.fromJson(json['aiContext'] as Map<String, dynamic>)
          : AiContextModel(),
    );
  }
}
