import 'dart:ui';
import '../component_model.dart';

class LoadingComponent extends ComponentModel {
  String color;
  double loadingSize;
  String label;

  LoadingComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.color = '#2196F3',
    this.loadingSize = 40,
    this.label = '加载中...',
  }) : super(type: 'loading');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'color': color,
        'loadingSize': loadingSize,
        'label': label,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    color = json['color'] as String? ?? '#2196F3';
    loadingSize = (json['loadingSize'] as num?)?.toDouble() ?? 40;
    label = json['label'] as String? ?? '加载中...';
  }

  factory LoadingComponent.fromJson(Map<String, dynamic> json) {
    final c = LoadingComponent(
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
      LoadingComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        color: color,
        loadingSize: loadingSize,
        label: label,
      );
}
