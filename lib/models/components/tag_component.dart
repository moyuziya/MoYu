import 'dart:ui';
import '../component_model.dart';

class TagComponent extends ComponentModel {
  String text;
  String backgroundColor;
  String textColor;
  double borderRadius;

  TagComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '标签',
    this.backgroundColor = '#E3F2FD',
    this.textColor = '#2196F3',
    this.borderRadius = 4,
  }) : super(type: 'tag');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
        'borderRadius': borderRadius,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '标签';
    backgroundColor = json['backgroundColor'] as String? ?? '#E3F2FD';
    textColor = json['textColor'] as String? ?? '#2196F3';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 4;
  }

  factory TagComponent.fromJson(Map<String, dynamic> json) {
    final c = TagComponent(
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
      TagComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        text: text,
        backgroundColor: backgroundColor,
        textColor: textColor,
        borderRadius: borderRadius,
      );
}
