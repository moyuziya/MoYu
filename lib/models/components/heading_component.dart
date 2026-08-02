import 'dart:ui';
import '../component_model.dart';

class HeadingComponent extends ComponentModel {
  String text;
  int level;
  String color;
  String fontWeight;

  HeadingComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '标题',
    this.level = 1,
    this.color = '#000000',
    this.fontWeight = 'bold',
  }) : super(type: 'heading');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'level': level,
        'color': color,
        'fontWeight': fontWeight,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '标题';
    level = json['level'] as int? ?? 1;
    color = json['color'] as String? ?? '#000000';
    fontWeight = json['fontWeight'] as String? ?? 'bold';
  }

  factory HeadingComponent.fromJson(Map<String, dynamic> json) {
    final c = HeadingComponent(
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
      HeadingComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        text: text,
        level: level,
        color: color,
        fontWeight: fontWeight,
      );
}
