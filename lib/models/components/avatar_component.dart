import 'dart:ui';
import '../component_model.dart';

class AvatarComponent extends ComponentModel {
  String initials;
  String backgroundColor;
  String textColor;
  String shape;

  AvatarComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.initials = 'AB',
    this.backgroundColor = '#2196F3',
    this.textColor = '#FFFFFF',
    this.shape = 'circle',
  }) : super(type: 'avatar');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'initials': initials,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
        'shape': shape,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    initials = json['initials'] as String? ?? 'AB';
    backgroundColor = json['backgroundColor'] as String? ?? '#2196F3';
    textColor = json['textColor'] as String? ?? '#FFFFFF';
    shape = json['shape'] as String? ?? 'circle';
  }

  factory AvatarComponent.fromJson(Map<String, dynamic> json) {
    final c = AvatarComponent(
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
      AvatarComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        initials: initials,
        backgroundColor: backgroundColor,
        textColor: textColor,
        shape: shape,
      );
}
