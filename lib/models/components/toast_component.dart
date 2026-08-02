import 'dart:ui';
import '../component_model.dart';

class ToastComponent extends ComponentModel {
  String message;
  String toastType;
  String backgroundColor;
  String textColor;

  ToastComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.message = '操作成功',
    this.toastType = 'success',
    this.backgroundColor = '#323232',
    this.textColor = '#FFFFFF',
  }) : super(type: 'toast');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'message': message,
        'toastType': toastType,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    message = json['message'] as String? ?? '操作成功';
    toastType = json['toastType'] as String? ?? 'success';
    backgroundColor = json['backgroundColor'] as String? ?? '#323232';
    textColor = json['textColor'] as String? ?? '#FFFFFF';
  }

  factory ToastComponent.fromJson(Map<String, dynamic> json) {
    final c = ToastComponent(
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
      ToastComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        message: message,
        toastType: toastType,
        backgroundColor: backgroundColor,
        textColor: textColor,
      );
}
