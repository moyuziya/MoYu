import 'dart:ui';
import '../component_model.dart';

class TabbarComponent extends ComponentModel {
  List<String> tabs;
  int activeIndex;
  String activeColor;
  String backgroundColor;

  TabbarComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    List<String>? tabs,
    this.activeIndex = 0,
    this.activeColor = '#2196F3',
    this.backgroundColor = '#FFFFFF',
  })  : tabs = tabs ?? ['首页', '发现', '我的'],
        super(type: 'tabbar');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'tabs': tabs,
        'activeIndex': activeIndex,
        'activeColor': activeColor,
        'backgroundColor': backgroundColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    tabs = (json['tabs'] as List?)?.cast<String>() ?? ['首页', '发现', '我的'];
    activeIndex = json['activeIndex'] as int? ?? 0;
    activeColor = json['activeColor'] as String? ?? '#2196F3';
    backgroundColor = json['backgroundColor'] as String? ?? '#FFFFFF';
  }

  factory TabbarComponent.fromJson(Map<String, dynamic> json) {
    final c = TabbarComponent(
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
      TabbarComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        tabs: List.from(tabs),
        activeIndex: activeIndex,
        activeColor: activeColor,
        backgroundColor: backgroundColor,
      );
}
