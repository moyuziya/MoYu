import 'package:flutter/material.dart';

class ComponentLibrary extends StatelessWidget {
  const ComponentLibrary({super.key});

  static const _categories = [
    {
      'label': '基础元素',
      'items': [
        {'type': 'text', 'label': '文本', 'icon': Icons.text_fields},
        {'type': 'heading', 'label': '标题', 'icon': Icons.title},
        {'type': 'paragraph', 'label': '段落', 'icon': Icons.subject},
        {'type': 'icon', 'label': '图标', 'icon': Icons.star_outline},
        {'type': 'divider', 'label': '分割线', 'icon': Icons.horizontal_rule},
        {'type': 'image', 'label': '图片', 'icon': Icons.image_outlined},
        {'type': 'rectangle', 'label': '矩形', 'icon': Icons.crop_square},
        {'type': 'circle', 'label': '圆形', 'icon': Icons.circle_outlined},
      ],
    },
    {
      'label': '表单控件',
      'items': [
        {'type': 'button', 'label': '按钮', 'icon': Icons.smart_button},
        {'type': 'input', 'label': '输入框', 'icon': Icons.input},
        {'type': 'textarea', 'label': '多行文本', 'icon': Icons.notes},
        {'type': 'checkbox', 'label': '复选框', 'icon': Icons.check_box_outlined},
        {'type': 'radio', 'label': '单选框', 'icon': Icons.radio_button_checked},
        {'type': 'toggle', 'label': '开关', 'icon': Icons.toggle_on_outlined},
        {'type': 'slider', 'label': '滑块', 'icon': Icons.linear_scale},
        {
          'type': 'select',
          'label': '下拉选择',
          'icon': Icons.arrow_drop_down_circle_outlined
        },
      ],
    },
    {
      'label': '导航组件',
      'items': [
        {'type': 'navbar', 'label': '导航栏', 'icon': Icons.web_asset},
        {'type': 'tabbar', 'label': '标签栏', 'icon': Icons.tab_outlined},
        {
          'type': 'sidebar',
          'label': '侧边栏',
          'icon': Icons.view_sidebar_outlined
        },
        {'type': 'breadcrumb', 'label': '面包屑', 'icon': Icons.more_horiz},
        {'type': 'pagination', 'label': '分页', 'icon': Icons.last_page},
        {'type': 'stepper', 'label': '步骤条', 'icon': Icons.linear_scale},
      ],
    },
    {
      'label': '数据展示',
      'items': [
        {'type': 'card', 'label': '卡片', 'icon': Icons.credit_card_outlined},
        {'type': 'list_item', 'label': '列表项', 'icon': Icons.list_alt_outlined},
        {'type': 'badge', 'label': '徽标', 'icon': Icons.fiber_manual_record},
        {'type': 'tag', 'label': '标签', 'icon': Icons.label_outline},
        {
          'type': 'avatar',
          'label': '头像',
          'icon': Icons.account_circle_outlined
        },
        {'type': 'progress_bar', 'label': '进度条', 'icon': Icons.horizontal_rule},
        {'type': 'stat_card', 'label': '统计卡片', 'icon': Icons.bar_chart},
      ],
    },
    {
      'label': '反馈组件',
      'items': [
        {'type': 'modal', 'label': '弹窗', 'icon': Icons.open_in_new},
        {'type': 'toast', 'label': '提示', 'icon': Icons.notifications_outlined},
        {'type': 'alert', 'label': '警告', 'icon': Icons.warning_amber_outlined},
        {'type': 'loading', 'label': '加载中', 'icon': Icons.hourglass_empty},
        {'type': 'empty_state', 'label': '空状态', 'icon': Icons.inbox_outlined},
      ],
    },
    {
      'label': '布局容器',
      'items': [
        {'type': 'container', 'label': '容器', 'icon': Icons.crop_square},
        {'type': 'tab_panel', 'label': '标签面板', 'icon': Icons.tab},
        {
          'type': 'row_layout',
          'label': '行布局',
          'icon': Icons.view_column_outlined
        },
        {
          'type': 'column_layout',
          'label': '列布局',
          'icon': Icons.view_agenda_outlined
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      color: const Color(0xFFF8F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 14, 12, 8),
            child: Text('组件库',
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF555555))),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: _categories
                  .map((cat) => _CategorySection(
                        label: cat['label'] as String,
                        items:
                            (cat['items'] as List).cast<Map<String, Object>>(),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  final String label;
  final List<Map<String, Object>> items;

  const _CategorySection({required this.label, required this.items});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 12),
        childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
        initiallyExpanded: true,
        title: Text(label,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF777777))),
        iconColor: const Color(0xFF999999),
        collapsedIconColor: const Color(0xFF999999),
        children: items
            .map((item) => _ComponentItem(
                  type: item['type'] as String,
                  label: item['label'] as String,
                  icon: item['icon'] as IconData,
                ))
            .toList(),
      ),
    );
  }
}

class _ComponentItem extends StatelessWidget {
  final String type;
  final String label;
  final IconData icon;

  const _ComponentItem(
      {required this.type, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Draggable<String>(
      data: type,
      feedback: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: Colors.blue),
            const SizedBox(width: 6),
            Text(label, style: const TextStyle(fontSize: 13)),
          ]),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.4, child: _tile()),
      child: _tile(),
    );
  }

  Widget _tile() {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(children: [
        Icon(icon, size: 14, color: const Color(0xFF666666)),
        const SizedBox(width: 7),
        Expanded(
            child: Text(label,
                style: const TextStyle(fontSize: 12, color: Color(0xFF333333)),
                overflow: TextOverflow.ellipsis)),
      ]),
    );
  }
}
