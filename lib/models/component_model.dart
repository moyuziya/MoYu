import 'dart:ui';
import 'interaction_model.dart';

/// 组件基类，所有 UI 组件都继承此类
abstract class ComponentModel {
  final String id;
  final String type;
  Offset position;
  Size size;
  int zIndex;
  List<InteractionModel> interactions;
  String? semanticLabel; // AI语义标签，如"登录按钮"、"用户名输入框"
  String? componentGroup; // 组件分组，如"header"、"form"

  ComponentModel({
    required this.id,
    required this.type,
    required this.position,
    required this.size,
    this.zIndex = 0,
    List<InteractionModel>? interactions,
    this.semanticLabel,
    this.componentGroup,
  }) : interactions = interactions ?? [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'position': {'x': position.dx, 'y': position.dy},
        'size': {'width': size.width, 'height': size.height},
        'zIndex': zIndex,
        'properties': propertiesToJson(),
        if (interactions.isNotEmpty)
          'interactions': interactions.map((i) => i.toJson()).toList(),
        if (semanticLabel != null) 'semanticLabel': semanticLabel,
        if (componentGroup != null) 'componentGroup': componentGroup,
      };

  /// 子类实现各自的属性序列化
  Map<String, dynamic> propertiesToJson();

  /// 子类实现各自的属性反序列化
  void propertiesFromJson(Map<String, dynamic> json);

  static Offset offsetFromJson(Map<String, dynamic> json) =>
      Offset((json['x'] as num).toDouble(), (json['y'] as num).toDouble());

  static Size sizeFromJson(Map<String, dynamic> json) => Size(
      (json['width'] as num).toDouble(), (json['height'] as num).toDouble());

  static List<InteractionModel> interactionsFromJson(
          Map<String, dynamic> json) =>
      (json['interactions'] as List<dynamic>?)
          ?.map((e) => InteractionModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      [];

  /// 复制组件（用于撤销/重做）
  ComponentModel copyWith({Offset? position, Size? size, int? zIndex});
}
