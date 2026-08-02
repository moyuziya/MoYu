import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import '../../providers/canvas_provider.dart';
import '../../models/components/text_component.dart';
import '../../models/components/button_component.dart';
import '../../models/components/input_component.dart';
import '../../models/components/container_component.dart';
import '../../models/components/image_component.dart';
import '../../utils/color_utils.dart';

class PropertyPanel extends StatelessWidget {
  const PropertyPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CanvasProvider>();
    final comp = provider.selectedComponent;

    return Container(
      width: 220,
      color: const Color(0xFFF8F8F8),
      child: comp == null ? _empty() : _buildPanel(context, provider, comp),
    );
  }

  Widget _empty() => const Center(
        child: Text('选中组件后\n可编辑属性',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 13)),
      );

  Widget _buildPanel(
      BuildContext context, CanvasProvider provider, dynamic comp) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        _sectionTitle('位置与尺寸'),
        _xyRow(context, provider, comp),
        _whRow(context, provider, comp),
        const SizedBox(height: 12),
        _sectionTitle('组件属性'),
        ..._componentProps(context, provider, comp),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => provider.removeComponent(comp.id),
          icon: const Icon(Icons.delete_outline, size: 16),
          label: const Text('删除组件'),
          style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(title,
            style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF888888))),
      );

  Widget _xyRow(BuildContext context, CanvasProvider provider, dynamic comp) {
    return Row(children: [
      Expanded(
          child: _numField(
              'X',
              comp.position.dx,
              (v) => provider.moveComponent(
                  comp.id, Offset(v, comp.position.dy)))),
      const SizedBox(width: 8),
      Expanded(
          child: _numField(
              'Y',
              comp.position.dy,
              (v) => provider.moveComponent(
                  comp.id, Offset(comp.position.dx, v)))),
    ]);
  }

  Widget _whRow(BuildContext context, CanvasProvider provider, dynamic comp) {
    return Row(children: [
      Expanded(
          child: _numField(
              'W',
              comp.size.width,
              (v) => provider.resizeComponent(
                  comp.id, Size(v, comp.size.height)))),
      const SizedBox(width: 8),
      Expanded(
          child: _numField(
              'H',
              comp.size.height,
              (v) =>
                  provider.resizeComponent(comp.id, Size(comp.size.width, v)))),
    ]);
  }

  List<Widget> _componentProps(
      BuildContext context, CanvasProvider provider, dynamic comp) {
    if (comp is TextComponent) return _textProps(context, provider, comp);
    if (comp is ButtonComponent) return _buttonProps(context, provider, comp);
    if (comp is InputComponent) return _inputProps(context, provider, comp);
    if (comp is ContainerComponent) {
      return _containerProps(context, provider, comp);
    }
    if (comp is ImageComponent) return _imageProps(context, provider, comp);
    return [];
  }

  List<Widget> _textProps(
          BuildContext context, CanvasProvider p, TextComponent c) =>
      [
        _textField(
            '文本内容', c.text, (v) => p.updateComponentProperty(c.id, 'text', v)),
        _numField('字号', c.fontSize,
            (v) => p.updateComponentProperty(c.id, 'fontSize', v)),
        _colorField(context, '颜色', c.color,
            (v) => p.updateComponentProperty(c.id, 'color', v)),
        _dropdownField('对齐', c.alignment, ['left', 'center', 'right'],
            (v) => p.updateComponentProperty(c.id, 'alignment', v)),
        _dropdownField('字重', c.fontWeight, ['normal', 'bold'],
            (v) => p.updateComponentProperty(c.id, 'fontWeight', v)),
      ];

  List<Widget> _buttonProps(
          BuildContext context, CanvasProvider p, ButtonComponent c) =>
      [
        _textField(
            '按钮文字', c.text, (v) => p.updateComponentProperty(c.id, 'text', v)),
        _numField('字号', c.fontSize,
            (v) => p.updateComponentProperty(c.id, 'fontSize', v)),
        _colorField(context, '背景色', c.backgroundColor,
            (v) => p.updateComponentProperty(c.id, 'backgroundColor', v)),
        _colorField(context, '文字色', c.textColor,
            (v) => p.updateComponentProperty(c.id, 'textColor', v)),
        _numField('圆角', c.borderRadius,
            (v) => p.updateComponentProperty(c.id, 'borderRadius', v)),
      ];

  List<Widget> _inputProps(
          BuildContext context, CanvasProvider p, InputComponent c) =>
      [
        _textField('占位文字', c.placeholder,
            (v) => p.updateComponentProperty(c.id, 'placeholder', v)),
        _numField('字号', c.fontSize,
            (v) => p.updateComponentProperty(c.id, 'fontSize', v)),
        _colorField(context, '边框色', c.borderColor,
            (v) => p.updateComponentProperty(c.id, 'borderColor', v)),
        _numField('圆角', c.borderRadius,
            (v) => p.updateComponentProperty(c.id, 'borderRadius', v)),
      ];

  List<Widget> _containerProps(
          BuildContext context, CanvasProvider p, ContainerComponent c) =>
      [
        _colorField(context, '背景色', c.backgroundColor,
            (v) => p.updateComponentProperty(c.id, 'backgroundColor', v)),
        _colorField(context, '边框色', c.borderColor,
            (v) => p.updateComponentProperty(c.id, 'borderColor', v)),
        _numField('边框宽', c.borderWidth,
            (v) => p.updateComponentProperty(c.id, 'borderWidth', v)),
        _numField('圆角', c.borderRadius,
            (v) => p.updateComponentProperty(c.id, 'borderRadius', v)),
      ];

  List<Widget> _imageProps(
          BuildContext context, CanvasProvider p, ImageComponent c) =>
      [
        _colorField(context, '背景色', c.backgroundColor,
            (v) => p.updateComponentProperty(c.id, 'backgroundColor', v)),
        _numField('圆角', c.borderRadius,
            (v) => p.updateComponentProperty(c.id, 'borderRadius', v)),
        _dropdownField('填充方式', c.fit, ['cover', 'contain', 'fill'],
            (v) => p.updateComponentProperty(c.id, 'fit', v)),
      ];

  Widget _numField(
      String label, double value, void Function(double) onChanged) {
    final ctrl = TextEditingController(text: value.toStringAsFixed(1));
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
            width: 36,
            child: Text(label,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF666666)))),
        Expanded(
          child: SizedBox(
            height: 30,
            child: TextField(
              controller: ctrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(fontSize: 12),
              decoration: const InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onSubmitted: (v) {
                final d = double.tryParse(v);
                if (d != null) onChanged(d);
              },
            ),
          ),
        ),
      ]),
    );
  }

  Widget _textField(
      String label, String value, void Function(String) onChanged) {
    final ctrl = TextEditingController(text: value);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
            width: 52,
            child: Text(label,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF666666)))),
        Expanded(
          child: SizedBox(
            height: 30,
            child: TextField(
              controller: ctrl,
              style: const TextStyle(fontSize: 12),
              decoration: const InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onSubmitted: onChanged,
            ),
          ),
        ),
      ]),
    );
  }

  Widget _colorField(BuildContext context, String label, String hexColor,
      void Function(String) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
            width: 52,
            child: Text(label,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF666666)))),
        GestureDetector(
          onTap: () => _showColorPicker(context, hexColor, onChanged),
          child: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: ColorUtils.fromHex(hexColor),
              border: Border.all(color: const Color(0xFFCCCCCC)),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(hexColor,
            style: const TextStyle(fontSize: 11, color: Color(0xFF888888))),
      ]),
    );
  }

  void _showColorPicker(
      BuildContext context, String current, void Function(String) onChanged) {
    Color pickerColor = ColorUtils.fromHex(current);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('选择颜色'),
        content: SingleChildScrollView(
          child: ColorPicker(
            pickerColor: pickerColor,
            onColorChanged: (c) => pickerColor = c,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('取消')),
          TextButton(
            onPressed: () {
              onChanged(ColorUtils.toHex(pickerColor));
              Navigator.pop(context);
            },
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }

  Widget _dropdownField(String label, String value, List<String> options,
      void Function(String) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        SizedBox(
            width: 52,
            child: Text(label,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF666666)))),
        Expanded(
          child: SizedBox(
            height: 30,
            child: DropdownButtonFormField<String>(
              value: value,
              isDense: true,
              decoration: const InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              style: const TextStyle(fontSize: 12, color: Colors.black87),
              items: options
                  .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                  .toList(),
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
          ),
        ),
      ]),
    );
  }
}
