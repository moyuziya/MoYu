import 'dart:ui';
import '../component_model.dart';

class ListItemComponent extends ComponentModel {
  String title;
  String subtitle;
  bool showArrow;
  bool showDivider;

  ListItemComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '列表项',
    this.subtitle = '',
    this.showArrow = true,
    this.showDivider = true,
  }) : super(type: 'list_item');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'subtitle': subtitle,
        'showArrow': showArrow,
        'showDivider': showDivider,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '列表项';
    subtitle = json['subtitle'] as String? ?? '';
    showArrow = json['showArrow'] as bool? ?? true;
    showDivider = json['showDivider'] as bool? ?? true;
  }

  factory ListItemComponent.fromJson(Map<String, dynamic> json) {
    final c = ListItemComponent(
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
      ListItemComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        subtitle: subtitle,
        showArrow: showArrow,
        showDivider: showDivider,
      );
}
