import 'dart:ui';
import '../component_model.dart';

class IconComponent extends ComponentModel {
  String iconName;
  String color;
  double iconSize;

  IconComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.iconName = 'star',
    this.color = '#333333',
    this.iconSize = 24,
  }) : super(type: 'icon');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'iconName': iconName,
        'color': color,
        'iconSize': iconSize,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    iconName = json['iconName'] as String? ?? 'star';
    color = json['color'] as String? ?? '#333333';
    iconSize = (json['iconSize'] as num?)?.toDouble() ?? 24;
  }

  factory IconComponent.fromJson(Map<String, dynamic> json) {
    final c = IconComponent(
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
      IconComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        iconName: iconName,
        color: color,
        iconSize: iconSize,
      );
}
