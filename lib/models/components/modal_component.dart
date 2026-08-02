import 'dart:ui';
import '../component_model.dart';

class ModalComponent extends ComponentModel {
  String title;
  String content;
  bool showCancel;
  String confirmText;
  String backgroundColor;

  ModalComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.title = '弹窗标题',
    this.content = '弹窗内容',
    this.showCancel = true,
    this.confirmText = '确认',
    this.backgroundColor = '#FFFFFF',
  }) : super(type: 'modal');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'title': title,
        'content': content,
        'showCancel': showCancel,
        'confirmText': confirmText,
        'backgroundColor': backgroundColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    title = json['title'] as String? ?? '弹窗标题';
    content = json['content'] as String? ?? '弹窗内容';
    showCancel = json['showCancel'] as bool? ?? true;
    confirmText = json['confirmText'] as String? ?? '确认';
    backgroundColor = json['backgroundColor'] as String? ?? '#FFFFFF';
  }

  factory ModalComponent.fromJson(Map<String, dynamic> json) {
    final c = ModalComponent(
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
      ModalComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        title: title,
        content: content,
        showCancel: showCancel,
        confirmText: confirmText,
        backgroundColor: backgroundColor,
      );
}
