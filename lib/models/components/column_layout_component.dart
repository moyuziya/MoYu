import 'dart:ui';
import '../component_model.dart';

class ColumnLayoutComponent extends ComponentModel {
  double gap;
  String backgroundColor;
  double padding;

  ColumnLayoutComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.gap = 8,
    this.backgroundColor = 'transparent',
    this.padding = 0,
  }) : super(type: 'column_layout');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'gap': gap,
        'backgroundColor': backgroundColor,
        'padding': padding,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    gap = (json['gap'] as num?)?.toDouble() ?? 8;
    backgroundColor = json['backgroundColor'] as String? ?? 'transparent';
    padding = (json['padding'] as num?)?.toDouble() ?? 0;
  }

  factory ColumnLayoutComponent.fromJson(Map<String, dynamic> json) {
    final c = ColumnLayoutComponent(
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
      ColumnLayoutComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        gap: gap,
        backgroundColor: backgroundColor,
        padding: padding,
      );
}
