import 'dart:ui';
import '../component_model.dart';

class BadgeComponent extends ComponentModel {
  String text;
  String backgroundColor;
  String textColor;

  BadgeComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '99+',
    this.backgroundColor = '#F44336',
    this.textColor = '#FFFFFF',
  }) : super(type: 'badge');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '99+';
    backgroundColor = json['backgroundColor'] as String? ?? '#F44336';
    textColor = json['textColor'] as String? ?? '#FFFFFF';
  }

  factory BadgeComponent.fromJson(Map<String, dynamic> json) {
    final c = BadgeComponent(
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
      BadgeComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        text: text,
        backgroundColor: backgroundColor,
        textColor: textColor,
      );
}
