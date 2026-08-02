import 'dart:ui';
import '../component_model.dart';

class InputComponent extends ComponentModel {
  String placeholder;
  String borderColor;
  double borderWidth;
  double borderRadius;
  double fontSize;

  InputComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.placeholder = '请输入内容',
    this.borderColor = '#CCCCCC',
    this.borderWidth = 1,
    this.borderRadius = 4,
    this.fontSize = 14,
  }) : super(type: 'input');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'placeholder': placeholder,
        'borderColor': borderColor,
        'borderWidth': borderWidth,
        'borderRadius': borderRadius,
        'fontSize': fontSize,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    placeholder = json['placeholder'] as String? ?? '请输入内容';
    borderColor = json['borderColor'] as String? ?? '#CCCCCC';
    borderWidth = (json['borderWidth'] as num?)?.toDouble() ?? 1;
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 4;
    fontSize = (json['fontSize'] as num?)?.toDouble() ?? 14;
  }

  factory InputComponent.fromJson(Map<String, dynamic> json) {
    final c = InputComponent(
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
    final c = InputComponent(
      id: id,
      position: position ?? this.position,
      size: size ?? this.size,
      zIndex: zIndex ?? this.zIndex,
      placeholder: placeholder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      borderRadius: borderRadius,
      fontSize: fontSize,
    );
    return c;
  }
}
