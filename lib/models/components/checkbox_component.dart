import 'dart:ui';
import '../component_model.dart';

class CheckboxComponent extends ComponentModel {
  String label;
  bool checked;
  String color;

  CheckboxComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.label = '选项',
    this.checked = false,
    this.color = '#2196F3',
  }) : super(type: 'checkbox');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'label': label,
        'checked': checked,
        'color': color,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    label = json['label'] as String? ?? '选项';
    checked = json['checked'] as bool? ?? false;
    color = json['color'] as String? ?? '#2196F3';
  }

  factory CheckboxComponent.fromJson(Map<String, dynamic> json) {
    final c = CheckboxComponent(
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
      CheckboxComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        label: label,
        checked: checked,
        color: color,
      );
}
