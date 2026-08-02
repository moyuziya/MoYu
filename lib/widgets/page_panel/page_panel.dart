import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/prototype_provider.dart';
import '../../providers/canvas_provider.dart';

class PagePanel extends StatelessWidget {
  const PagePanel({super.key});

  @override
  Widget build(BuildContext context) {
    final proto = context.watch<PrototypeProvider>();
    final canvas = context.read<CanvasProvider>();

    return Container(
      height: 44,
      color: const Color(0xFF1E1E1E),
      child: Row(
        children: [
          // 新建页面按钮
          InkWell(
            onTap: () {
              proto.addPage();
              final page = proto.currentPage;
              if (page != null) canvas.setPage(page);
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.add, color: Colors.white54, size: 16),
                SizedBox(width: 4),
                Text('新页面',
                    style: TextStyle(color: Colors.white54, fontSize: 12)),
              ]),
            ),
          ),
          const VerticalDivider(width: 1, color: Colors.white12),
          // 页面标签列表
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: proto.pages.length,
              itemBuilder: (context, i) {
                final page = proto.pages[i];
                final isActive = page.id == proto.currentPageId;
                return _PageTab(
                  page: page,
                  isActive: isActive,
                  canDelete: proto.pages.length > 1,
                  onTap: () =>
                      proto.switchPage(page.id, canvasProvider: canvas),
                  onDelete: () => proto.removePage(page.id),
                  onRename: (name) => proto.renamePage(page.id, name),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PageTab extends StatefulWidget {
  final dynamic page;
  final bool isActive;
  final bool canDelete;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final void Function(String) onRename;

  const _PageTab({
    required this.page,
    required this.isActive,
    required this.canDelete,
    required this.onTap,
    required this.onDelete,
    required this.onRename,
  });

  @override
  State<_PageTab> createState() => _PageTabState();
}

class _PageTabState extends State<_PageTab> {
  bool _editing = false;
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.page.name as String);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onDoubleTap: () => setState(() {
        _editing = true;
        _ctrl.text = widget.page.name as String;
      }),
      child: Container(
        constraints: const BoxConstraints(minWidth: 80, maxWidth: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: widget.isActive ? const Color(0xFF2C2C2C) : Colors.transparent,
          border: widget.isActive
              ? const Border(
                  top: BorderSide(color: Color(0xFF2196F3), width: 2))
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_editing)
              SizedBox(
                width: 80,
                child: TextField(
                  controller: _ctrl,
                  autofocus: true,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  decoration: const InputDecoration(
                      border: InputBorder.none, isDense: true),
                  onSubmitted: (v) {
                    widget.onRename(v.trim().isEmpty
                        ? widget.page.name as String
                        : v.trim());
                    setState(() => _editing = false);
                  },
                  onTapOutside: (_) => setState(() => _editing = false),
                ),
              )
            else
              Flexible(
                child: Text(
                  widget.page.name as String,
                  style: TextStyle(
                    color: widget.isActive ? Colors.white : Colors.white54,
                    fontSize: 12,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            if (widget.isActive && widget.canDelete) ...[
              const SizedBox(width: 4),
              GestureDetector(
                onTap: widget.onDelete,
                child: const Icon(Icons.close, color: Colors.white38, size: 14),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
