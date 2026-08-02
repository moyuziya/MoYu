import 'dart:ui';
import '../component_model.dart';

class SelectComponent extends ComponentModel {
  String placeholder;
  List<String> options;
  String borderColor;
  double borderRadius;

  SelectComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.placeholder = '请选择',
    List<String>? options,
    this.borderColor = '#CCCCCC',
    this.borderRadius = 4,
  })  : options = options ?? ['选项1', '选项2'],
        super(type: 'select');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'placeholder': placeholder,
        'options': options,
        'borderColor': borderColor,
        'borderRadius': borderRadius,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    placeholder = json['placeholder'] as String? ?? '请选择';
    options = (json['options'] as List?)?.cast<String>() ?? ['选项1', '选项2'];
    borderColor = json['borderColor'] as String? ?? '#CCCCCC';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 4;
  }

  factory SelectComponent.fromJson(Map<String, dynamic> json) {
    final c = SelectComponent(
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
      SelectComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        placeholder: placeholder,
        options: List.from(options),
        borderColor: borderColor,
        borderRadius: borderRadius,
      );
}
