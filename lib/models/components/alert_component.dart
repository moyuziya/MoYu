import 'dart:ui';
import '../component_model.dart';

class AlertComponent extends ComponentModel {
  String message;
  String alertType;
  String backgroundColor;
  String textColor;

  AlertComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    this.message = '这是一条提示',
    this.alertType = 'info',
    this.backgroundColor = '#E3F2FD',
    this.textColor = '#1565C0',
  }) : super(type: 'alert');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'message': message,
        'alertType': alertType,
        'backgroundColor': backgroundColor,
        'textColor': textColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    message = json['message'] as String? ?? '这是一条提示';
    alertType = json['alertType'] as String? ?? 'info';
    backgroundColor = json['backgroundColor'] as String? ?? '#E3F2FD';
    textColor = json['textColor'] as String? ?? '#1565C0';
  }

  factory AlertComponent.fromJson(Map<String, dynamic> json) {
    final c = AlertComponent(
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
      AlertComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        message: message,
        alertType: alertType,
        backgroundColor: backgroundColor,
        textColor: textColor,
      );
}
