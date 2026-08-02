import 'dart:ui';
import '../component_model.dart';

class TabPanelComponent extends ComponentModel {
  List<String> tabs;
  int activeIndex;
  String activeColor;

  TabPanelComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    List<String>? tabs,
    this.activeIndex = 0,
    this.activeColor = '#2196F3',
  })  : tabs = tabs ?? ['标签1', '标签2'],
        super(type: 'tab_panel');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'tabs': tabs,
        'activeIndex': activeIndex,
        'activeColor': activeColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    tabs = (json['tabs'] as List?)?.cast<String>() ?? ['标签1', '标签2'];
    activeIndex = json['activeIndex'] as int? ?? 0;
    activeColor = json['activeColor'] as String? ?? '#2196F3';
  }

  factory TabPanelComponent.fromJson(Map<String, dynamic> json) {
    final c = TabPanelComponent(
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
      TabPanelComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        tabs: List.from(tabs),
        activeIndex: activeIndex,
        activeColor: activeColor,
      );
}
