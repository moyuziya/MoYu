import 'dart:ui';
import '../component_model.dart';

class DividerComponent extends ComponentModel {
  String color;
  double thickness;
  String orientation;

  DividerComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.color = '#E0E0E0',
    this.thickness = 1,
    this.orientation = 'horizontal',
  }) : super(type: 'divider');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'color': color,
        'thickness': thickness,
        'orientation': orientation,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    color = json['color'] as String? ?? '#E0E0E0';
    thickness = (json['thickness'] as num?)?.toDouble() ?? 1;
    orientation = json['orientation'] as String? ?? 'horizontal';
  }

  factory DividerComponent.fromJson(Map<String, dynamic> json) {
    final c = DividerComponent(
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
      DividerComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        color: color,
        thickness: thickness,
        orientation: orientation,
      );
}
