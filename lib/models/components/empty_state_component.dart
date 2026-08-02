import 'dart:ui';
import '../component_model.dart';

class EmptyStateComponent extends ComponentModel {
  String title;
  String subtitle;
  String iconName;

  EmptyStateComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '暂无数据',
    this.subtitle = '',
    this.iconName = 'inbox',
  }) : super(type: 'empty_state');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'subtitle': subtitle,
        'iconName': iconName,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '暂无数据';
    subtitle = json['subtitle'] as String? ?? '';
    iconName = json['iconName'] as String? ?? 'inbox';
  }

  factory EmptyStateComponent.fromJson(Map<String, dynamic> json) {
    final c = EmptyStateComponent(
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
      EmptyStateComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        subtitle: subtitle,
        iconName: iconName,
      );
}
