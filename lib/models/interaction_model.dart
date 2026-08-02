/// 交互触发器类型
enum InteractionTrigger { tap, hover, longPress }

/// 交互动作类型
enum InteractionAction { navigate, showOverlay, scrollTo, none }

/// 页面跳转过渡动画
enum TransitionType { push, fade, slideUp, slideLeft, none }

class InteractionModel {
  final String trigger; // 'tap' | 'hover' | 'long_press'
  final String action; // 'navigate' | 'show_overlay' | 'scroll_to'
  final String? targetPageId;
  final String? targetComponentId;
  final String
      transition; // 'push' | 'fade' | 'slide_up' | 'slide_left' | 'none'
  final int duration; // ms

  const InteractionModel({
    required this.trigger,
    required this.action,
    this.targetPageId,
    this.targetComponentId,
    this.transition = 'push',
    this.duration = 300,
  });

  Map<String, dynamic> toJson() => {
        'trigger': trigger,
        'action': action,
        if (targetPageId != null) 'targetPageId': targetPageId,
        if (targetComponentId != null) 'targetComponentId': targetComponentId,
        'transition': transition,
        'duration': duration,
      };

  factory InteractionModel.fromJson(Map<String, dynamic> json) =>
      InteractionModel(
        trigger: json['trigger'] as String? ?? 'tap',
        action: json['action'] as String? ?? 'navigate',
        targetPageId: json['targetPageId'] as String?,
        targetComponentId: json['targetComponentId'] as String?,
        transition: json['transition'] as String? ?? 'push',
        duration: json['duration'] as int? ?? 300,
      );
}
