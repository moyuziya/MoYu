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
    final ComponentModel? component = switch (type) {
      'text' => TextComponent.fromJson(json),
      'button' => ButtonComponent.fromJson(json),
      'input' => InputComponent.fromJson(json),
      'container' => ContainerComponent.fromJson(json),
      'image' => ImageComponent.fromJson(json),
      'heading' => HeadingComponent.fromJson(json),
      'paragraph' => ParagraphComponent.fromJson(json),
      'icon' => IconComponent.fromJson(json),
      'divider' => DividerComponent.fromJson(json),
      'rectangle' || 'circle' => ShapeComponent.fromJson(json),
      'textarea' => TextareaComponent.fromJson(json),
      'checkbox' => CheckboxComponent.fromJson(json),
      'radio' => RadioComponent.fromJson(json),
      'toggle' => ToggleComponent.fromJson(json),
      'slider' => SliderComponent.fromJson(json),
      'select' => SelectComponent.fromJson(json),
      'navbar' => NavbarComponent.fromJson(json),
      'tabbar' => TabbarComponent.fromJson(json),
      'sidebar' => SidebarComponent.fromJson(json),
      'breadcrumb' => BreadcrumbComponent.fromJson(json),
      'pagination' => PaginationComponent.fromJson(json),
      'stepper' => StepperComponent.fromJson(json),
      'card' => CardComponent.fromJson(json),
      'list_item' => ListItemComponent.fromJson(json),
      'badge' => BadgeComponent.fromJson(json),
      'tag' => TagComponent.fromJson(json),
      'avatar' => AvatarComponent.fromJson(json),
      'progress_bar' => ProgressBarComponent.fromJson(json),
      'stat_card' => StatCardComponent.fromJson(json),
      'modal' => ModalComponent.fromJson(json),
      'toast' => ToastComponent.fromJson(json),
      'alert' => AlertComponent.fromJson(json),
      'loading' => LoadingComponent.fromJson(json),
      'empty_state' => EmptyStateComponent.fromJson(json),
      'tab_panel' => TabPanelComponent.fromJson(json),
      'row_layout' => RowLayoutComponent.fromJson(json),
      'column_layout' => ColumnLayoutComponent.fromJson(json),
      _ => null,
    };

    if (component == null) return null;
    component.interactions = ComponentModel.interactionsFromJson(json);
    component.semanticLabel = json['semanticLabel'] as String?;
    component.componentGroup = json['componentGroup'] as String?;
    return component;
  }
}
