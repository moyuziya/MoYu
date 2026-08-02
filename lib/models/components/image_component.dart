import 'dart:ui';
import '../component_model.dart';

class ImageComponent extends ComponentModel {
  String fit; // 'cover' | 'contain' | 'fill'
  double borderRadius;
  String backgroundColor; // 占位符背景色

  ImageComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.fit = 'cover',
    this.borderRadius = 0,
    this.backgroundColor = '#E0E0E0',
  }) : super(type: 'image');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'fit': fit,
        'borderRadius': borderRadius,
        'backgroundColor': backgroundColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    fit = json['fit'] as String? ?? 'cover';
    borderRadius = (json['borderRadius'] as num?)?.toDouble() ?? 0;
    backgroundColor = json['backgroundColor'] as String? ?? '#E0E0E0';
  }

  factory ImageComponent.fromJson(Map<String, dynamic> json) {
    final c = ImageComponent(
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
    final c = ImageComponent(
      id: id,
      position: position ?? this.position,
      size: size ?? this.size,
      zIndex: zIndex ?? this.zIndex,
      fit: fit,
      borderRadius: borderRadius,
      backgroundColor: backgroundColor,
    );
    return c;
  }
}
