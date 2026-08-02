import 'dart:ui';
import '../component_model.dart';

class CardComponent extends ComponentModel {
  String title;
  String subtitle;
  String backgroundColor;
  double borderRadius;
  double elevation;

  CardComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '卡片标题',
    this.subtitle = '副标题',
    this.backgroundColor = '#FFFFFF',
    this.borderRadius = 8,
    this.elevation = 2,
  }) : super(type: 'card');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'subtitle': subtitle,
        'backgroundColor': backgroundColor,
        'borderRadius': borderRadius,
        'elevation': elevation,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '卡片标题';
    subtitle = json['subtitle'] as String? ?? '副标题';
    backgroundColor = json['backgroundColor'] as String? ?? '#FFFFFF';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 8;
    elevation = (json['elevation'] as num?)?.toDouble() ?? 2;
  }

  factory CardComponent.fromJson(Map<String, dynamic> json) {
    final c = CardComponent(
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
      CardComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        subtitle: subtitle,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
        elevation: elevation,
      );
}
