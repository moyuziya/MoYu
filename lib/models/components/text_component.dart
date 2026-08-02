import 'dart:ui';
import '../component_model.dart';

class TextComponent extends ComponentModel {
  String text;
  double fontSize;
  String fontWeight; // 'normal' | 'bold'
  String color;
  String alignment; // 'left' | 'center' | 'right'

  TextComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '文本',
    this.fontSize = 16,
    this.fontWeight = 'normal',
    this.color = '#000000',
    this.alignment = 'left',
  }) : super(type: 'text');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'fontSize': fontSize,
        'fontWeight': fontWeight,
        'color': color,
        'alignment': alignment,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '文本';
    fontSize = (json['fontSize'] as num?)?.toDouble() ?? 16;
    fontWeight = json['fontWeight'] as String? ?? 'normal';
    color = json['color'] as String? ?? '#000000';
    alignment = json['alignment'] as String? ?? 'left';
  }

  factory TextComponent.fromJson(Map<String, dynamic> json) {
    final c = TextComponent(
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
  ComponentModel copyWith({Offset? position, Size? size, int? zIndex}) {
    final c = TextComponent(
      id: id,
      position: position ?? this.position,
      size: size ?? this.size,
      zIndex: zIndex ?? this.zIndex,
      text: text,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      alignment: alignment,
    );
    return c;
  }
}
