import 'dart:ui';
import '../component_model.dart';

class SliderComponent extends ComponentModel {
  double value;
  double min;
  double max;
  String activeColor;

  SliderComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.value = 50,
    this.min = 0,
    this.max = 100,
    this.activeColor = '#2196F3',
  }) : super(type: 'slider');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'value': value,
        'min': min,
        'max': max,
        'activeColor': activeColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    value = (json['value'] as num?)?.toDouble() ?? 50;
    min = (json['min'] as num?)?.toDouble() ?? 0;
    max = (json['max'] as num?)?.toDouble() ?? 100;
    activeColor = json['activeColor'] as String? ?? '#2196F3';
  }

  factory SliderComponent.fromJson(Map<String, dynamic> json) {
    final c = SliderComponent(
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
      SliderComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        value: value,
        min: min,
        max: max,
        activeColor: activeColor,
      );
}
