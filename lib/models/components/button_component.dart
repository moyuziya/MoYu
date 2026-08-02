import 'dart:ui';
import '../component_model.dart';

class ButtonComponent extends ComponentModel {
  String text;
  String backgroundColor;
  String textColor;
  double borderRadius;
  double fontSize;

  ButtonComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.text = '按钮',
    this.backgroundColor = '#2196F3',
    this.textColor = '#FFFFFF',
    this.borderRadius = 8,
    this.fontSize = 16,
  }) : super(type: 'button');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'text': text,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
        'borderRadius': borderRadius,
        'fontSize': fontSize,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    text = json['text'] as String? ?? '按钮';
    backgroundColor = json['backgroundColor'] as String? ?? '#2196F3';
    textColor = json['textColor'] as String? ?? '#FFFFFF';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 8;
    fontSize = (json['fontSize'] as num?)?.toDouble() ?? 16;
  }

  factory ButtonComponent.fromJson(Map<String, dynamic> json) {
    final c = ButtonComponent(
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
    final c = ButtonComponent(
      id: id,
      position: position ?? this.position,
      size: size ?? this.size,
      zIndex: zIndex ?? this.zIndex,
      text: text,
      backgroundColor: backgroundColor,
      textColor: textColor,
      borderRadius: borderRadius,
      fontSize: fontSize,
    );
    return c;
  }
}
