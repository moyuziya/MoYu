import 'dart:ui';
import '../component_model.dart';

class BreadcrumbComponent extends ComponentModel {
  List<String> items;
  String separator;
  String color;

  BreadcrumbComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    List<String>? items,
    this.separator = '/',
    this.color = '#666666',
  })  : items = items ?? ['首页', '分类', '详情'],
        super(type: 'breadcrumb');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'items': items,
        'separator': separator,
        'color': color,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    items = (json['items'] as List?)?.cast<String>() ?? ['首页', '分类', '详情'];
    separator = json['separator'] as String? ?? '/';
    color = json['color'] as String? ?? '#666666';
  }

  factory BreadcrumbComponent.fromJson(Map<String, dynamic> json) {
    final c = BreadcrumbComponent(
      id: json['id'] as String,
      position: ComponentModel.offsetFromJson(
          json['position'] as Map<String, dynamic>),
      size: ComponentModel.sizeFromJson(json['size'] as Map<String, dynamic>),
      zIndex: json['zIndex'] as int? ?? 0,
    );
    c.propertiesFromJson(json['properties'] as Map<String, dynamic>? ?? {});
    return c;
  }

  @override
  ComponentModel copyWith({Offset? position, Size? size, int? zIndex}) =>
      BreadcrumbComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        items: List.from(items),
        separator: separator,
        color: color,
      );
}
