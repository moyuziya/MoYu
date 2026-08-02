import 'dart:ui';
import '../component_model.dart';

class SidebarComponent extends ComponentModel {
  List<String> items;
  String backgroundColor;
  String activeColor;

  SidebarComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    List<String>? items,
    this.backgroundColor = '#F5F5F5',
    this.activeColor = '#2196F3',
  })  : items = items ?? ['菜单1', '菜单2', '菜单3'],
        super(type: 'sidebar');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'items': items,
        'backgroundColor': backgroundColor,
        'activeColor': activeColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    items = (json['items'] as List?)?.cast<String>() ?? ['菜单1', '菜单2', '菜单3'];
    backgroundColor = json['backgroundColor'] as String? ?? '#F5F5F5';
    activeColor = json['activeColor'] as String? ?? '#2196F3';
  }

  factory SidebarComponent.fromJson(Map<String, dynamic> json) {
    final c = SidebarComponent(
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
      SidebarComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        items: List.from(items),
        backgroundColor: backgroundColor,
        activeColor: activeColor,
      );
}
