import 'dart:ui';
import '../component_model.dart';

class NavbarComponent extends ComponentModel {
  String title;
  String backgroundColor;
  String textColor;
  bool showBack;

  NavbarComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '页面标题',
    this.backgroundColor = '#FFFFFF',
    this.textColor = '#000000',
    this.showBack = true,
  }) : super(type: 'navbar');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
        'showBack': showBack,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '页面标题';
    backgroundColor = json['backgroundColor'] as String? ?? '#FFFFFF';
    textColor = json['textColor'] as String? ?? '#000000';
    showBack = json['showBack'] as bool? ?? true;
  }

  factory NavbarComponent.fromJson(Map<String, dynamic> json) {
    final c = NavbarComponent(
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
      NavbarComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        backgroundColor: backgroundColor,
        textColor: textColor,
        showBack: showBack,
      );
}
