import 'dart:ui';
import '../component_model.dart';

class ParagraphComponent extends ComponentModel {
  String text;
  double fontSize;
  String color;
  double lineHeight;

  ParagraphComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '段落文本',
    this.fontSize = 14,
    this.color = '#333333',
    this.lineHeight = 1.5,
  }) : super(type: 'paragraph');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'fontSize': fontSize,
        'color': color,
        'lineHeight': lineHeight,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '段落文本';
    fontSize = (json['fontSize'] as num?)?.toDouble() ?? 14;
    color = json['color'] as String? ?? '#333333';
    lineHeight = (json['lineHeight'] as num?)?.toDouble() ?? 1.5;
  }

  factory ParagraphComponent.fromJson(Map<String, dynamic> json) {
    final c = ParagraphComponent(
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
      ParagraphComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        text: text,
        fontSize: fontSize,
        color: color,
        lineHeight: lineHeight,
      );
}
