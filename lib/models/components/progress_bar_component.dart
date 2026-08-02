import 'dart:ui';
import '../component_model.dart';

class ProgressBarComponent extends ComponentModel {
  double value;
  String color;
  String backgroundColor;
  double borderRadius;

  ProgressBarComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.value = 60,
    this.color = '#2196F3',
    this.backgroundColor = '#E0E0E0',
    this.borderRadius = 4,
  }) : super(type: 'progress_bar');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'value': value,
        'color': color,
        'backgroundColor': backgroundColor,
        'borderRadius': borderRadius,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    value = (json['value'] as num?)?.toDouble() ?? 60;
    color = json['color'] as String? ?? '#2196F3';
    backgroundColor = json['backgroundColor'] as String? ?? '#E0E0E0';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 4;
  }

  factory ProgressBarComponent.fromJson(Map<String, dynamic> json) {
    final c = ProgressBarComponent(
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
      ProgressBarComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        value: value,
        color: color,
        backgroundColor: backgroundColor,
        borderRadius: borderRadius,
      );
}
