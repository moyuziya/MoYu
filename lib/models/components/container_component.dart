import 'dart:ui';
import '../component_model.dart';

class ContainerComponent extends ComponentModel {
  String backgroundColor;
  String borderColor;
  double borderWidth;
  double borderRadius;

  ContainerComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.backgroundColor = '#F5F5F5',
    this.borderColor = '#E0E0E0',
    this.borderWidth = 1,
    this.borderRadius = 8,
  }) : super(type: 'container');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'backgroundColor': backgroundColor,
        'borderColor': borderColor,
        'borderWidth': borderWidth,
        'borderRadius': borderRadius,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    backgroundColor = json['backgroundColor'] as String? ?? '#F5F5F5';
    borderColor = json['borderColor'] as String? ?? '#E0E0E0';
    borderWidth = (json['borderWidth'] as num?)?.toDouble() ?? 1;
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 8;
  }

  factory ContainerComponent.fromJson(Map<String, dynamic> json) {
    final c = ContainerComponent(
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
    final c = ContainerComponent(
      id: id,
      position: position ?? this.position,
      size: size ?? this.size,
      zIndex: zIndex ?? this.zIndex,
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: borderWidth,
      borderRadius: borderRadius,
    );
    return c;
  }
}
