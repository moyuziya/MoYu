import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/prototype_provider.dart';
import '../models/interaction_model.dart';
import '../widgets/canvas/component_renderer.dart';

/// 全屏预览/演示模式
class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final proto = context.watch<PrototypeProvider>();
    final pageId = proto.currentPreviewPageId;
    final page = proto.prototype.pages.firstWhere(
      (p) => p.id == pageId,
      orElse: () => proto.prototype.pages.first,
    );
    final canvas = page.canvas;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 画布居中显示
          Center(
            child: Container(
              width: canvas.width,
              height: canvas.height,
              color: Colors.white,
              child: Stack(
                children: page.components
                    .sorted()
                    .map((c) => Positioned(
                          left: c.position.dx,
                          top: c.position.dy,
                          child: GestureDetector(
                            onTap: c.interactions.isEmpty
                                ? null
                                : () =>
                                    _handleTap(context, c.interactions, proto),
                            child: ComponentRenderer(component: c),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
          // 顶部控制栏
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _PreviewBar(proto: proto),
          ),
        ],
      ),
    );
  }

  void _handleTap(BuildContext context, List<InteractionModel> interactions,
      PrototypeProvider proto) {
    for (final interaction in interactions) {
      if (interaction.trigger == 'tap') {
        if (interaction.action == 'navigate' &&
            interaction.targetPageId != null) {
          proto.navigatePreview(interaction.targetPageId!);
        }
        break;
      }
    }
  }
}

class _PreviewBar extends StatelessWidget {
  final PrototypeProvider proto;
  const _PreviewBar({required this.proto});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: Colors.black.withAlpha(180),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          if (proto.canPreviewGoBack)
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
              onPressed: proto.previewGoBack,
              tooltip: '返回',
            ),
          const SizedBox(width: 8),
          Text(
            _currentPageName(proto),
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: proto.exitPreview,
            icon: const Icon(Icons.edit_outlined,
                color: Colors.white70, size: 16),
            label: const Text('退出预览',
                style: TextStyle(color: Colors.white70, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  String _currentPageName(PrototypeProvider proto) {
    try {
      return proto.prototype.pages
          .firstWhere((p) => p.id == proto.currentPreviewPageId)
          .name;
    } catch (_) {
      return '';
    }
  }
}

extension _SortedComponents on List {
  List sorted() =>
      [...this]..sort((a, b) => (a.zIndex as int).compareTo(b.zIndex as int));
}
