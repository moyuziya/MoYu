import 'dart:ui';
import '../component_model.dart';

class StatCardComponent extends ComponentModel {
  String title;
  String value;
  String trend;
  bool trendUp;
  String backgroundColor;

  StatCardComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '总用户',
    this.value = '12,345',
    this.trend = '+12%',
    this.trendUp = true,
    this.backgroundColor = '#FFFFFF',
  }) : super(type: 'stat_card');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'value': value,
        'trend': trend,
        'trendUp': trendUp,
        'backgroundColor': backgroundColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '总用户';
    value = json['value'] as String? ?? '12,345';
    trend = json['trend'] as String? ?? '+12%';
    trendUp = json['trendUp'] as bool? ?? true;
    backgroundColor = json['backgroundColor'] as String? ?? '#FFFFFF';
  }

  factory StatCardComponent.fromJson(Map<String, dynamic> json) {
    final c = StatCardComponent(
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
      StatCardComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        value: value,
        trend: trend,
        trendUp: trendUp,
        backgroundColor: backgroundColor,
      );
}
