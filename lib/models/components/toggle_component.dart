import 'dart:ui';
import '../component_model.dart';

class ToggleComponent extends ComponentModel {
  String label;
  bool enabled;
  String activeColor;

  ToggleComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.label = '开关',
    this.enabled = false,
    this.activeColor = '#2196F3',
  }) : super(type: 'toggle');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'label': label,
        'enabled': enabled,
        'activeColor': activeColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    label = json['label'] as String? ?? '开关';
    enabled = json['enabled'] as bool? ?? false;
    activeColor = json['activeColor'] as String? ?? '#2196F3';
  }

  factory ToggleComponent.fromJson(Map<String, dynamic> json) {
    final c = ToggleComponent(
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
      ToggleComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        label: label,
        enabled: enabled,
        activeColor: activeColor,
      );
}
