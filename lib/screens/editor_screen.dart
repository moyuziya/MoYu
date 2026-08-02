import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/canvas_provider.dart';
import '../providers/prototype_provider.dart';
import '../providers/selection_provider.dart';
import '../widgets/canvas/canvas_widget.dart';
import '../widgets/component_library/component_library.dart';
import '../widgets/property_panel/property_panel.dart';
import '../widgets/toolbar/toolbar_widget.dart';
import 'preview_screen.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final canvas = context.read<CanvasProvider>();
      context.read<PrototypeProvider>().load(canvas);
    });
  }

  @override
  Widget build(BuildContext context) {
    final canvas = context.read<CanvasProvider>();
    final proto = context.watch<PrototypeProvider>();
    final selection = context.read<SelectionProvider>();

    // 预览模式：全屏展示
    if (proto.isPreviewMode) return const PreviewScreen();

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyZ, control: true): () =>
            canvas.undo(),
        const SingleActivator(LogicalKeyboardKey.keyZ,
            control: true, shift: true): () => canvas.redo(),
        const SingleActivator(LogicalKeyboardKey.keyS, control: true): () =>
            proto.save(),
        const SingleActivator(LogicalKeyboardKey.keyA, control: true): () =>
            selection.selectAll(canvas.components.map((c) => c.id).toList()),
        const SingleActivator(LogicalKeyboardKey.delete): () {
          for (final id in selection.selectedIds.toList()) {
            canvas.removeComponent(id);
          }
          selection.clearSelection();
        },
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            selection.clearSelection(),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          body: Column(
            children: [
              const ToolbarWidget(),
              Expanded(
                child: Row(
                  children: [
                    const ComponentLibrary(),
                    const VerticalDivider(width: 1),
                    const Expanded(child: CanvasWidget()),
                    const VerticalDivider(width: 1),
                    const PropertyPanel(),
                  ],
                ),
              ),
              const _PagePanel(),
            ],
          ),
        ),
      ),
    );
  }
}

class _PagePanel extends StatelessWidget {
  const _PagePanel();

  @override
  Widget build(BuildContext context) {
    final proto = context.watch<PrototypeProvider>();
    final canvas = context.read<CanvasProvider>();

    return Container(
      height: 40,
      color: const Color(0xFFF0F0F0),
      child: Row(
        children: [
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              itemCount: proto.pages.length,
              itemBuilder: (context, i) {
                final page = proto.pages[i];
                final isCurrent = page.id == proto.currentPageId;
                return GestureDetector(
                  onTap: () =>
                      proto.switchPage(page.id, canvasProvider: canvas),
                  onDoubleTap: () =>
                      _renamePage(context, proto, page.id, page.name),
                  child: Container(
                    margin: const EdgeInsets.only(right: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: isCurrent ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(4),
                      border: isCurrent
                          ? Border.all(color: const Color(0xFFCCCCCC))
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      page.name,
                      style: TextStyle(
                        fontSize: 12,
                        color: isCurrent
                            ? const Color(0xFF333333)
                            : const Color(0xFF888888),
                        fontWeight:
                            isCurrent ? FontWeight.w500 : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add, size: 16, color: Color(0xFF666666)),
            onPressed: () => proto.addPage(),
            tooltip: '新增页面',
            padding: const EdgeInsets.symmetric(horizontal: 8),
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }

  void _renamePage(BuildContext context, PrototypeProvider proto, String id,
      String current) {
    final ctrl = TextEditingController(text: current);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('重命名页面'),
        content: TextField(
            controller: ctrl,
            autofocus: true,
            decoration: const InputDecoration(isDense: true)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('取消')),
          TextButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                proto.renamePage(id, ctrl.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('确认'),
          ),
        ],
      ),
    );
  }
}
