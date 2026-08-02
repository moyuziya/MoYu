import 'dart:ui';
import '../component_model.dart';

class PaginationComponent extends ComponentModel {
  int total;
  int current;
  String color;

  PaginationComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.total = 10,
    this.current = 1,
    this.color = '#2196F3',
  }) : super(type: 'pagination');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'total': total,
        'current': current,
        'color': color,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    total = json['total'] as int? ?? 10;
    current = json['current'] as int? ?? 1;
    color = json['color'] as String? ?? '#2196F3';
  }

  factory PaginationComponent.fromJson(Map<String, dynamic> json) {
    final c = PaginationComponent(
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
      PaginationComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        total: total,
        current: current,
        color: color,
      );
}
