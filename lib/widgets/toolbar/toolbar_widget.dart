import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/canvas_provider.dart';
import '../../providers/prototype_provider.dart';

class ToolbarWidget extends StatelessWidget {
  const ToolbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final canvas = context.watch<CanvasProvider>();
    final proto = context.watch<PrototypeProvider>();

    return Container(
      height: 48,
      color: const Color(0xFF2C2C2C),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Text('Mo 原型设计',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
          const SizedBox(width: 16),
          _divider(),
          _btn(Icons.add, '新建', () => _confirmNew(context, proto, canvas)),
          _btn(Icons.folder_open, '打开', () => proto.load(canvas)),
          _btn(Icons.save, '保存', () async {
            await proto.save();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('已保存'), duration: Duration(seconds: 2)),
              );
            }
          }),
          _divider(),
          _btn(Icons.undo, '撤销', canvas.canUndo ? canvas.undo : null),
          _btn(Icons.redo, '重做', canvas.canRedo ? canvas.redo : null),
          _divider(),
          IconButton(
            icon: const Icon(Icons.remove, color: Colors.white70, size: 18),
            onPressed: () => canvas.setScale(canvas.scale - 0.1),
            tooltip: '缩小',
          ),
          Text('${(canvas.scale * 100).round()}%',
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white70, size: 18),
            onPressed: () => canvas.setScale(canvas.scale + 0.1),
            tooltip: '放大',
          ),
          const Spacer(),
          _presetButton(context, canvas, '手机', 375, 812),
          const SizedBox(width: 4),
          _presetButton(context, canvas, '平板', 768, 1024),
          const SizedBox(width: 4),
          _presetButton(context, canvas, '桌面', 1440, 900),
          _divider(),
          _btn(
            proto.isPreviewMode
                ? Icons.edit_outlined
                : Icons.play_arrow_outlined,
            proto.isPreviewMode ? '退出预览' : '预览',
            () => proto.isPreviewMode
                ? proto.exitPreview()
                : proto.enterPreview(),
          ),
        ],
      ),
    );
  }

  Widget _btn(IconData icon, String tooltip, VoidCallback? onPressed) {
    return IconButton(
      icon: Icon(icon,
          color: onPressed != null ? Colors.white70 : Colors.white30, size: 18),
      onPressed: onPressed,
      tooltip: tooltip,
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 24,
        color: Colors.white24,
        margin: const EdgeInsets.symmetric(horizontal: 4),
      );

  Widget _presetButton(BuildContext context, CanvasProvider canvas,
      String label, double w, double h) {
    return TextButton(
      onPressed: () => canvas.updateCanvasConfig(width: w, height: h),
      style: TextButton.styleFrom(
        foregroundColor: Colors.white70,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text('$label ${w.toInt()}×${h.toInt()}',
          style: const TextStyle(fontSize: 11)),
    );
  }

  void _confirmNew(
      BuildContext context, PrototypeProvider proto, CanvasProvider canvas) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('新建原型'),
        content: const Text('当前未保存的内容将丢失，确认新建？'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('取消')),
          TextButton(
            onPressed: () {
              proto.newPrototype(canvas);
              Navigator.pop(context);
            },
            child: const Text('确认'),
          ),
        ],
      ),
    );
  }
}
