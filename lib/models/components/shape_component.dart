import 'dart:ui';
import '../component_model.dart';

class ShapeComponent extends ComponentModel {
  String fillColor;
  String strokeColor;
  double strokeWidth;
  double borderRadius;

  ShapeComponent({
    required super.id,
    required super.type,
    required super.position,
    required super.size,
    super.zIndex,
    this.fillColor = '#E3F2FD',
    this.strokeColor = '#2196F3',
    this.strokeWidth = 1,
    this.borderRadius = 0,
  });

  @override
  Map<String, dynamic> propertiesToJson() => {
        'fillColor': fillColor,
        'strokeColor': strokeColor,
        'strokeWidth': strokeWidth,
        'borderRadius': borderRadius,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    fillColor = json['fillColor'] as String? ?? '#E3F2FD';
    strokeColor = json['strokeColor'] as String? ?? '#2196F3';
    strokeWidth = (json['strokeWidth'] as num?)?.toDouble() ?? 1;
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 0;
  }

  factory ShapeComponent.fromJson(Map<String, dynamic> json) {
    final c = ShapeComponent(
      id: json['id'] as String,
      type: json['type'] as String,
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
      ShapeComponent(
        id: id,
        type: type,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        fillColor: fillColor,
        strokeColor: strokeColor,
        strokeWidth: strokeWidth,
        borderRadius: borderRadius,
      );
}
