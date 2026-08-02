import 'dart:ui';
import 'package:uuid/uuid.dart';
import '../models/component_model.dart';
import '../models/components/text_component.dart';
import '../models/components/button_component.dart';
import '../models/components/input_component.dart';
import '../models/components/container_component.dart';
import '../models/components/image_component.dart';
import '../models/components/heading_component.dart';
import '../models/components/paragraph_component.dart';
import '../models/components/icon_component.dart';
import '../models/components/divider_component.dart';
import '../models/components/shape_component.dart';
import '../models/components/textarea_component.dart';
import '../models/components/checkbox_component.dart';
import '../models/components/radio_component.dart';
import '../models/components/toggle_component.dart';
import '../models/components/slider_component.dart';
import '../models/components/select_component.dart';
import '../models/components/navbar_component.dart';
import '../models/components/tabbar_component.dart';
import '../models/components/sidebar_component.dart';
import '../models/components/breadcrumb_component.dart';
import '../models/components/pagination_component.dart';
import '../models/components/stepper_component.dart';
import '../models/components/card_component.dart';
import '../models/components/list_item_component.dart';
import '../models/components/badge_component.dart';
import '../models/components/tag_component.dart';
import '../models/components/avatar_component.dart';
import '../models/components/progress_bar_component.dart';
import '../models/components/stat_card_component.dart';
import '../models/components/modal_component.dart';
import '../models/components/toast_component.dart';
import '../models/components/alert_component.dart';
import '../models/components/loading_component.dart';
import '../models/components/empty_state_component.dart';
import '../models/components/tab_panel_component.dart';
import '../models/components/row_layout_component.dart';
import '../models/components/column_layout_component.dart';

const _uuid = Uuid();

class ComponentFactory {
  /// Component types that can be created, serialized, and rendered by Mo.
  ///
  /// Keep this list in sync with [create] and [PageModel.parseComponent]. Tests
  /// verify that every entry can complete a JSON round trip.
  static const supportedTypes = <String>[
    'text',
    'heading',
    'paragraph',
    'icon',
    'divider',
    'image',
    'rectangle',
    'circle',
    'button',
    'input',
    'textarea',
    'checkbox',
    'radio',
    'toggle',
    'slider',
    'select',
    'navbar',
    'tabbar',
    'sidebar',
    'breadcrumb',
    'pagination',
    'stepper',
    'card',
    'list_item',
    'badge',
    'tag',
    'avatar',
    'progress_bar',
    'stat_card',
    'modal',
    'toast',
    'alert',
    'loading',
    'empty_state',
    'container',
    'tab_panel',
    'row_layout',
    'column_layout',
  ];

  static ComponentModel create(String type, {Offset? position}) {
    final id = _uuid.v4();
    final pos = position ?? const Offset(50, 50);

    switch (type) {
      // 基础元素
      case 'text':
        return TextComponent(id: id, position: pos, size: const Size(160, 32));
      case 'heading':
        return HeadingComponent(
            id: id, position: pos, size: const Size(200, 48));
      case 'paragraph':
        return ParagraphComponent(
            id: id, position: pos, size: const Size(240, 80));
      case 'icon':
        return IconComponent(id: id, position: pos, size: const Size(40, 40));
      case 'divider':
        return DividerComponent(
            id: id, position: pos, size: const Size(200, 16));
      case 'image':
        return ImageComponent(
            id: id, position: pos, size: const Size(120, 120));
      case 'rectangle':
        return ShapeComponent(
            id: id,
            position: pos,
            size: const Size(120, 80),
            type: 'rectangle');
      case 'circle':
        return ShapeComponent(
            id: id, position: pos, size: const Size(80, 80), type: 'circle');
      // 表单控件
      case 'button':
        return ButtonComponent(
            id: id, position: pos, size: const Size(120, 44));
      case 'input':
        return InputComponent(id: id, position: pos, size: const Size(200, 40));
      case 'textarea':
        return TextareaComponent(
            id: id, position: pos, size: const Size(200, 100));
      case 'checkbox':
        return CheckboxComponent(
            id: id, position: pos, size: const Size(160, 32));
      case 'radio':
        return RadioComponent(id: id, position: pos, size: const Size(160, 32));
      case 'toggle':
        return ToggleComponent(
            id: id, position: pos, size: const Size(120, 36));
      case 'slider':
        return SliderComponent(
            id: id, position: pos, size: const Size(200, 40));
      case 'select':
        return SelectComponent(
            id: id, position: pos, size: const Size(160, 40));
      // 导航组件
      case 'navbar':
        return NavbarComponent(
            id: id, position: pos, size: const Size(375, 56));
      case 'tabbar':
        return TabbarComponent(
            id: id, position: pos, size: const Size(375, 56));
      case 'sidebar':
        return SidebarComponent(
            id: id, position: pos, size: const Size(200, 400));
      case 'breadcrumb':
        return BreadcrumbComponent(
            id: id, position: pos, size: const Size(240, 32));
      case 'pagination':
        return PaginationComponent(
            id: id, position: pos, size: const Size(240, 40));
      case 'stepper':
        return StepperComponent(
            id: id, position: pos, size: const Size(300, 60));
      // 数据展示
      case 'card':
        return CardComponent(id: id, position: pos, size: const Size(200, 160));
      case 'list_item':
        return ListItemComponent(
            id: id, position: pos, size: const Size(300, 56));
      case 'badge':
        return BadgeComponent(id: id, position: pos, size: const Size(60, 24));
      case 'tag':
        return TagComponent(id: id, position: pos, size: const Size(80, 28));
      case 'avatar':
        return AvatarComponent(id: id, position: pos, size: const Size(48, 48));
      case 'progress_bar':
        return ProgressBarComponent(
            id: id, position: pos, size: const Size(200, 20));
      case 'stat_card':
        return StatCardComponent(
            id: id, position: pos, size: const Size(160, 100));
      // 反馈组件
      case 'modal':
        return ModalComponent(
            id: id, position: pos, size: const Size(320, 200));
      case 'toast':
        return ToastComponent(id: id, position: pos, size: const Size(240, 48));
      case 'alert':
        return AlertComponent(id: id, position: pos, size: const Size(300, 60));
      case 'loading':
        return LoadingComponent(
            id: id, position: pos, size: const Size(80, 80));
      case 'empty_state':
        return EmptyStateComponent(
            id: id, position: pos, size: const Size(240, 160));
      // 布局容器
      case 'container':
        return ContainerComponent(
            id: id, position: pos, size: const Size(200, 150));
      case 'tab_panel':
        return TabPanelComponent(
            id: id, position: pos, size: const Size(300, 200));
      case 'row_layout':
        return RowLayoutComponent(
            id: id, position: pos, size: const Size(300, 80));
      case 'column_layout':
        return ColumnLayoutComponent(
            id: id, position: pos, size: const Size(160, 200));
      default:
        return TextComponent(id: id, position: pos, size: const Size(160, 32));
    }
  }

  static String newId() => _uuid.v4();
}
