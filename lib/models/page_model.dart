import 'component_model.dart';
import 'components/text_component.dart';
import 'components/button_component.dart';
import 'components/input_component.dart';
import 'components/container_component.dart';
import 'components/image_component.dart';
import 'components/heading_component.dart';
import 'components/paragraph_component.dart';
import 'components/icon_component.dart';
import 'components/divider_component.dart';
import 'components/shape_component.dart';
import 'components/textarea_component.dart';
import 'components/checkbox_component.dart';
import 'components/radio_component.dart';
import 'components/toggle_component.dart';
import 'components/slider_component.dart';
import 'components/select_component.dart';
import 'components/navbar_component.dart';
import 'components/tabbar_component.dart';
import 'components/sidebar_component.dart';
import 'components/breadcrumb_component.dart';
import 'components/pagination_component.dart';
import 'components/stepper_component.dart';
import 'components/card_component.dart';
import 'components/list_item_component.dart';
import 'components/badge_component.dart';
import 'components/tag_component.dart';
import 'components/avatar_component.dart';
import 'components/progress_bar_component.dart';
import 'components/stat_card_component.dart';
import 'components/modal_component.dart';
import 'components/toast_component.dart';
import 'components/alert_component.dart';
import 'components/loading_component.dart';
import 'components/empty_state_component.dart';
import 'components/tab_panel_component.dart';
import 'components/row_layout_component.dart';
import 'components/column_layout_component.dart';

class CanvasConfig {
  double width;
  double height;
  String backgroundColor;
  bool snapToGrid;
  double gridSize;

  CanvasConfig({
    this.width = 375,
    this.height = 812,
    this.backgroundColor = '#FFFFFF',
    this.snapToGrid = false,
    this.gridSize = 8.0,
  });

  Map<String, dynamic> toJson() => {
        'width': width,
        'height': height,
        'backgroundColor': backgroundColor,
        'snapToGrid': snapToGrid,
        'gridSize': gridSize,
      };

  factory CanvasConfig.fromJson(Map<String, dynamic> json) => CanvasConfig(
        width: (json['width'] as num?)?.toDouble() ?? 375,
        height: (json['height'] as num?)?.toDouble() ?? 812,
        backgroundColor: json['backgroundColor'] as String? ?? '#FFFFFF',
        snapToGrid: json['snapToGrid'] as bool? ?? false,
        gridSize: (json['gridSize'] as num?)?.toDouble() ?? 8.0,
      );
}

class PageModel {
  String id;
  String name;
  String description;
  int order;
  CanvasConfig canvas;
  List<ComponentModel> components;

  PageModel({
    required this.id,
    this.name = '页面',
    this.description = '',
    this.order = 0,
    CanvasConfig? canvas,
    List<ComponentModel>? components,
  })  : canvas = canvas ?? CanvasConfig(),
        components = components ?? [];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'order': order,
        'canvas': canvas.toJson(),
        'components': components.map((c) => c.toJson()).toList(),
      };

  factory PageModel.fromJson(Map<String, dynamic> json) {
    final comps = (json['components'] as List<dynamic>? ?? [])
        .map((e) => parseComponent(e as Map<String, dynamic>))
        .whereType<ComponentModel>()
        .toList();
    return PageModel(
      id: json['id'] as String,
      name: json['name'] as String? ?? '页面',
      description: json['description'] as String? ?? '',
      order: json['order'] as int? ?? 0,
      canvas: json['canvas'] != null
          ? CanvasConfig.fromJson(json['canvas'] as Map<String, dynamic>)
          : CanvasConfig(),
      components: comps,
    );
  }

  static ComponentModel? parseComponent(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    switch (type) {
      case 'text': return TextComponent.fromJson(json);
      case 'button': return ButtonComponent.fromJson(json);
      case 'input': return InputComponent.fromJson(json);
      case 'container': return ContainerComponent.fromJson(json);
      case 'image': return ImageComponent.fromJson(json);
      case 'heading': return HeadingComponent.fromJson(json);
      case 'paragraph': return ParagraphComponent.fromJson(json);
      case 'icon': return IconComponent.fromJson(json);
      case 'divider': return DividerComponent.fromJson(json);
      case 'rectangle': return ShapeComponent.fromJson(json);
      case 'circle': return ShapeComponent.fromJson(json);
      case 'textarea': return TextareaComponent.fromJson(json);
      case 'checkbox': return CheckboxComponent.fromJson(json);
      case 'radio': return RadioComponent.fromJson(json);
      case 'toggle': return ToggleComponent.fromJson(json);
      case 'slider': return SliderComponent.fromJson(json);
      case 'select': return SelectComponent.fromJson(json);
      case 'navbar': return NavbarComponent.fromJson(json);
      case 'tabbar': return TabbarComponent.fromJson(json);
      case 'sidebar': return SidebarComponent.fromJson(json);
      case 'breadcrumb': return BreadcrumbComponent.fromJson(json);
      case 'pagination': return PaginationComponent.fromJson(json);
      case 'stepper': return StepperComponent.fromJson(json);
      case 'card': return CardComponent.fromJson(json);
      case 'list_item': return ListItemComponent.fromJson(json);
      case 'badge': return BadgeComponent.fromJson(json);
      case 'tag': return TagComponent.fromJson(json);
      case 'avatar': return AvatarComponent.fromJson(json);
      case 'progress_bar': return ProgressBarComponent.fromJson(json);
      case 'stat_card': return StatCardComponent.fromJson(json);
      case 'modal': return ModalComponent.fromJson(json);
      case 'toast': return ToastComponent.fromJson(json);
      case 'alert': return AlertComponent.fromJson(json);
      case 'loading': return LoadingComponent.fromJson(json);
      case 'empty_state': return EmptyStateComponent.fromJson(json);
      case 'tab_panel': return TabPanelComponent.fromJson(json);
      case 'row_layout': return RowLayoutComponent.fromJson(json);
      case 'column_layout': return ColumnLayoutComponent.fromJson(json);
      default: return null;
    }
  }
}
