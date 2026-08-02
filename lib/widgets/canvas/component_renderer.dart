import 'package:flutter/material.dart';
import '../../models/component_model.dart';
import '../../models/components/text_component.dart';
import '../../models/components/button_component.dart';
import '../../models/components/input_component.dart';
import '../../models/components/container_component.dart';
import '../../models/components/image_component.dart';
import '../../models/components/heading_component.dart';
import '../../models/components/paragraph_component.dart';
import '../../models/components/icon_component.dart';
import '../../models/components/shape_component.dart';
import '../../utils/color_utils.dart';

/// 将 ComponentModel 渲染为对应的 Flutter Widget
class ComponentRenderer extends StatelessWidget {
  final ComponentModel component;
  final bool isSelected;

  const ComponentRenderer({
    super.key,
    required this.component,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget child;
    switch (component.type) {
      case 'text':
        child = _buildText(component as TextComponent);
      case 'button':
        child = _buildButton(component as ButtonComponent);
      case 'input':
        child = _buildInput(component as InputComponent);
      case 'container':
        child = _buildContainer(component as ContainerComponent);
      case 'image':
        child = _buildImage(component as ImageComponent);
      case 'heading':
        child = _buildHeading(component as HeadingComponent);
      case 'paragraph':
        child = _buildParagraph(component as ParagraphComponent);
      case 'icon':
        child = _buildIcon(component as IconComponent);
      case 'divider':
        child = _buildDivider();
      case 'rectangle':
      case 'circle':
        child = _buildShape(component as ShapeComponent);
      case 'textarea':
        child = _buildPlaceholder(Icons.notes, '多行文本');
      case 'checkbox':
        child = _buildPlaceholder(Icons.check_box_outlined, '复选框');
      case 'radio':
        child = _buildPlaceholder(Icons.radio_button_checked, '单选框');
      case 'toggle':
        child = _buildPlaceholder(Icons.toggle_on_outlined, '开关');
      case 'slider':
        child = _buildPlaceholder(Icons.linear_scale, '滑块');
      case 'select':
        child =
            _buildPlaceholder(Icons.arrow_drop_down_circle_outlined, '下拉选择');
      case 'navbar':
        child = _buildPlaceholder(Icons.web_asset, '导航栏');
      case 'tabbar':
        child = _buildPlaceholder(Icons.tab_outlined, '标签栏');
      case 'sidebar':
        child = _buildPlaceholder(Icons.view_sidebar_outlined, '侧边栏');
      case 'breadcrumb':
        child = _buildPlaceholder(Icons.more_horiz, '面包屑');
      case 'pagination':
        child = _buildPlaceholder(Icons.last_page, '分页');
      case 'stepper':
        child = _buildPlaceholder(Icons.linear_scale, '步骤条');
      case 'card':
        child = _buildPlaceholder(Icons.credit_card_outlined, '卡片');
      case 'list_item':
        child = _buildPlaceholder(Icons.list_alt_outlined, '列表项');
      case 'badge':
        child = _buildPlaceholder(Icons.fiber_manual_record, '徽标');
      case 'tag':
        child = _buildPlaceholder(Icons.label_outline, '标签');
      case 'avatar':
        child = _buildPlaceholder(Icons.account_circle_outlined, '头像');
      case 'progress_bar':
        child = _buildPlaceholder(Icons.horizontal_rule, '进度条');
      case 'stat_card':
        child = _buildPlaceholder(Icons.bar_chart, '统计卡片');
      case 'modal':
        child = _buildPlaceholder(Icons.open_in_new, '弹窗');
      case 'toast':
        child = _buildPlaceholder(Icons.notifications_outlined, '提示');
      case 'alert':
        child = _buildPlaceholder(Icons.warning_amber_outlined, '警告');
      case 'loading':
        child = _buildPlaceholder(Icons.hourglass_empty, '加载中');
      case 'empty_state':
        child = _buildPlaceholder(Icons.inbox_outlined, '空状态');
      case 'tab_panel':
        child = _buildPlaceholder(Icons.tab, '标签面板');
      case 'row_layout':
        child = _buildPlaceholder(Icons.view_column_outlined, '行布局');
      case 'column_layout':
        child = _buildPlaceholder(Icons.view_agenda_outlined, '列布局');
      default:
        child = const SizedBox.shrink();
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          width: component.size.width,
          height: component.size.height,
          child: child,
        ),
        if (isSelected) _buildSelectionBorder(),
      ],
    );
  }

  Widget _buildSelectionBorder() {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.blue, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildText(TextComponent c) {
    return Align(
      alignment: _parseAlignment(c.alignment),
      child: Text(
        c.text,
        style: TextStyle(
          fontSize: c.fontSize,
          fontWeight:
              c.fontWeight == 'bold' ? FontWeight.bold : FontWeight.normal,
          color: ColorUtils.fromHex(c.color),
        ),
      ),
    );
  }

  Widget _buildButton(ButtonComponent c) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: ColorUtils.fromHex(c.backgroundColor),
          borderRadius: BorderRadius.circular(c.borderRadius),
        ),
        alignment: Alignment.center,
        child: Text(
          c.text,
          style: TextStyle(
            fontSize: c.fontSize,
            color: ColorUtils.fromHex(c.textColor),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildInput(InputComponent c) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
            color: ColorUtils.fromHex(c.borderColor), width: c.borderWidth),
        borderRadius: BorderRadius.circular(c.borderRadius),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.centerLeft,
      child: Text(c.placeholder,
          style: TextStyle(fontSize: c.fontSize, color: Colors.grey[400])),
    );
  }

  Widget _buildContainer(ContainerComponent c) {
    return Container(
      decoration: BoxDecoration(
        color: ColorUtils.fromHex(c.backgroundColor),
        border: Border.all(
            color: ColorUtils.fromHex(c.borderColor), width: c.borderWidth),
        borderRadius: BorderRadius.circular(c.borderRadius),
      ),
    );
  }

  Widget _buildImage(ImageComponent c) {
    return Container(
      decoration: BoxDecoration(
        color: ColorUtils.fromHex(c.backgroundColor),
        borderRadius: BorderRadius.circular(c.borderRadius),
      ),
      child: Center(
        child: Icon(Icons.image_outlined,
            size: component.size.width * 0.4, color: Colors.grey[500]),
      ),
    );
  }

  Widget _buildHeading(HeadingComponent c) {
    final sizes = [32.0, 26.0, 22.0, 18.0, 16.0, 14.0];
    final fontSize = c.level >= 1 && c.level <= 6 ? sizes[c.level - 1] : 24.0;
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        c.text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: ColorUtils.fromHex(c.color),
        ),
      ),
    );
  }

  Widget _buildParagraph(ParagraphComponent c) {
    return Align(
      alignment: Alignment.topLeft,
      child: Text(
        c.text,
        style: TextStyle(
            fontSize: c.fontSize,
            color: ColorUtils.fromHex(c.color),
            height: 1.6),
      ),
    );
  }

  Widget _buildIcon(IconComponent c) {
    return Center(
      child: Icon(Icons.star_outline,
          size: component.size.width * 0.6, color: ColorUtils.fromHex(c.color)),
    );
  }

  Widget _buildDivider() {
    return const Center(child: Divider(thickness: 1));
  }

  Widget _buildShape(ShapeComponent c) {
    final isCircle = c.type == 'circle';
    return Container(
      decoration: BoxDecoration(
        color: ColorUtils.fromHex(c.fillColor),
        border: Border.all(
            color: ColorUtils.fromHex(c.strokeColor), width: c.strokeWidth),
        borderRadius: isCircle
            ? BorderRadius.circular(component.size.width / 2)
            : BorderRadius.circular(c.borderRadius),
      ),
    );
  }

  Widget _buildPlaceholder(IconData icon, String label) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        border: Border.all(color: const Color(0xFFDDDDDD)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: const Color(0xFF999999)),
            const SizedBox(height: 2),
            Text(label,
                style: const TextStyle(fontSize: 10, color: Color(0xFF999999))),
          ],
        ),
      ),
    );
  }

  Alignment _parseAlignment(String alignment) {
    switch (alignment) {
      case 'center':
        return Alignment.center;
      case 'right':
        return Alignment.centerRight;
      default:
        return Alignment.centerLeft;
    }
  }
}
