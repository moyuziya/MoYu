import 'dart:ui';
import '../component_model.dart';

class TextareaComponent extends ComponentModel {
  String placeholder;
  String borderColor;
  double borderRadius;
  double fontSize;
  int rows;

  TextareaComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.placeholder = '请输入内容',
    this.borderColor = '#CCCCCC',
    this.borderRadius = 4,
    this.fontSize = 14,
    this.rows = 4,
  }) : super(type: 'textarea');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'placeholder': placeholder,
        'borderColor': borderColor,
        'borderRadius': borderRadius,
        'fontSize': fontSize,
        'rows': rows,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    placeholder = json['placeholder'] as String? ?? '请输入内容';
    borderColor = json['borderColor'] as String? ?? '#CCCCCC';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 4;
    fontSize = (json['fontSize'] as num?)?.toDouble() ?? 14;
    rows = json['rows'] as int? ?? 4;
  }

  factory TextareaComponent.fromJson(Map<String, dynamic> json) {
    final c = TextareaComponent(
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
      TextareaComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        placeholder: placeholder,
        borderColor: borderColor,
        borderRadius: borderRadius,
        fontSize: fontSize,
        rows: rows,
      );
}
