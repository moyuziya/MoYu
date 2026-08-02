import 'dart:ui';
import '../component_model.dart';

class StepperComponent extends ComponentModel {
  List<String> steps;
  int currentStep;
  String activeColor;

  StepperComponent({
    required super.id,
    required super.position,
    required super.size,
    super.zIndex,
    List<String>? steps,
    this.currentStep = 0,
    this.activeColor = '#2196F3',
  })  : steps = steps ?? ['步骤1', '步骤2', '步骤3'],
        super(type: 'stepper');

  @override
  Map<String, dynamic> propertiesToJson() => {
        'steps': steps,
        'currentStep': currentStep,
        'activeColor': activeColor,
      };

  @override
  void propertiesFromJson(Map<String, dynamic> json) {
    steps = (json['steps'] as List?)?.cast<String>() ?? ['步骤1', '步骤2', '步骤3'];
    currentStep = json['currentStep'] as int? ?? 0;
    activeColor = json['activeColor'] as String? ?? '#2196F3';
  }

  factory StepperComponent.fromJson(Map<String, dynamic> json) {
    final c = StepperComponent(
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
      StepperComponent(
        id: id,
        position: position ?? this.position,
        size: size ?? this.size,
        zIndex: zIndex ?? this.zIndex,
        steps: List.from(steps),
        currentStep: currentStep,
        activeColor: activeColor,
      );
}
