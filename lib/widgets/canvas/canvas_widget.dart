import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../providers/canvas_provider.dart';
import '../../providers/selection_provider.dart';
import '../../models/component_model.dart';
import 'component_renderer.dart';
import 'selection_overlay.dart' show ResizeOverlay;
import 'guide_lines_painter.dart';

class CanvasWidget extends StatefulWidget {
  const CanvasWidget({super.key});

  @override
  State<CanvasWidget> createState() => _CanvasWidgetState();
}

class _CanvasWidgetState extends State<CanvasWidget> {
  Offset? _dragStart;
  Offset? _componentDragStart;
  String? _draggingId;
  List<GuideLine> _guideLines = [];

  // 框选状态
  bool _isBoxSelecting = false;

  @override
  Widget build(BuildContext context) {
    final canvasP = context.watch<CanvasProvider>();
    final selectionP = context.watch<SelectionProvider>();
    final canvas = canvasP.canvasConfig;
    if (canvas == null) {
      return const Center(
          child: Text('请选择或创建页面', style: TextStyle(color: Colors.grey)));
    }

    return ClipRect(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) {
          selectionP.clearSelection();
          canvasP.selectComponent(null);
        },
        onPanStart: (d) {
          final canvasPos =
              _globalToCanvas(d.globalPosition, context, canvas, canvasP.scale);
          _isBoxSelecting = true;
          selectionP.startBoxSelect(canvasPos);
        },
        onPanUpdate: (d) {
          if (!_isBoxSelecting) return;
          final canvasPos =
              _globalToCanvas(d.globalPosition, context, canvas, canvasP.scale);
          selectionP.updateBoxSelect(canvasPos);
        },
        onPanEnd: (_) {
          if (!_isBoxSelecting) return;
          _isBoxSelecting = false;
          final rects = <String, Rect>{};
          for (final c in canvasP.components) {
            rects[c.id] = Rect.fromLTWH(
                c.position.dx, c.position.dy, c.size.width, c.size.height);
          }
          selectionP.endBoxSelect(rects);
        },
        child: Container(
          color: const Color(0xFFE8E8E8),
          child: Center(
            child: Transform.scale(
              scale: canvasP.scale,
              child: Container(
                width: canvas.width,
                height: canvas.height,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withAlpha(40),
                        blurRadius: 16,
                        offset: const Offset(0, 4))
                  ],
                ),
                child: DragTarget<String>(
                  onAcceptWithDetails: (details) {
                    final screenSize = MediaQuery.of(context).size;
                    final canvasLeft = (screenSize.width -
                            160 -
                            220 -
                            canvas.width * canvasP.scale) /
                        2;
                    final canvasTop = (screenSize.height -
                            48 -
                            44 -
                            canvas.height * canvasP.scale) /
                        2;
                    final x = (details.offset.dx - canvasLeft) / canvasP.scale;
                    final y = (details.offset.dy - canvasTop) / canvasP.scale;
                    canvasP.addComponent(details.data,
                        position: Offset(x.clamp(0, canvas.width - 50),
                            y.clamp(0, canvas.height - 30)));
                    selectionP.select(canvasP.components.last.id);
                  },
                  builder: (context, _, __) => Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // 网格背景
                      CustomPaint(
                        size: Size(canvas.width, canvas.height),
                        painter: _GridPainter(gridSize: canvas.gridSize),
                      ),
                      // 组件层
                      ...canvasP.components
                          .map((c) => _buildComponent(c, canvasP, selectionP)),
                      // 对齐辅助线
                      if (_guideLines.isNotEmpty)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: CustomPaint(
                              painter: GuideLinesPainter(_guideLines),
                            ),
                          ),
                        ),
                      // 框选矩形
                      if (selectionP.selectionRect != null)
                        Positioned.fill(
                          child: IgnorePointer(
                            child: CustomPaint(
                              painter:
                                  _BoxSelectPainter(selectionP.selectionRect!),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComponent(ComponentModel component, CanvasProvider canvasP,
      SelectionProvider selectionP) {
    final isSelected = selectionP.isSelected(component.id) ||
        canvasP.selectedId == component.id;

    return Positioned(
      left: component.position.dx,
      top: component.position.dy,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (d) {
          final additive = HardwareKeyboard.instance.isShiftPressed;
          selectionP.select(component.id, additive: additive);
          canvasP.selectComponent(component.id);
          _isBoxSelecting = false;
        },
        onPanStart: (d) {
          _draggingId = component.id;
          _dragStart = d.globalPosition;
          _componentDragStart = component.position;
          selectionP.select(component.id);
          canvasP.selectComponent(component.id);
          _isBoxSelecting = false;
        },
        onPanUpdate: (d) {
          if (_draggingId != component.id) return;
          final delta = (d.globalPosition - _dragStart!) / canvasP.scale;
          final rawPos = _componentDragStart! + delta;

          // 计算辅助线和吸附
          final others = <String, ({Offset position, Size size})>{};
          for (final c in canvasP.components) {
            others[c.id] = (position: c.position, size: c.size);
          }
          final (snappedPos, lines) = AlignmentHelper.compute(
            draggingId: component.id,
            position: rawPos,
            size: component.size,
            others: others,
          );
          setState(() => _guideLines = lines);
          canvasP.moveComponent(component.id, snappedPos);
        },
        onPanEnd: (_) {
          _draggingId = null;
          _dragStart = null;
          _componentDragStart = null;
          setState(() => _guideLines = []);
        },
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ComponentRenderer(component: component, isSelected: false),
            if (isSelected)
              ResizeOverlay(
                componentId: component.id,
                left: 0,
                top: 0,
                width: component.size.width,
                height: component.size.height,
              ),
          ],
        ),
      ),
    );
  }

  Offset _globalToCanvas(
      Offset global, BuildContext context, dynamic canvas, double scale) {
    final screenSize = MediaQuery.of(context).size;
    final canvasLeft =
        (screenSize.width - 160 - 220 - (canvas.width as double) * scale) / 2;
    final canvasTop =
        (screenSize.height - 48 - 44 - (canvas.height as double) * scale) / 2;
    return Offset(
      (global.dx - canvasLeft) / scale,
      (global.dy - canvasTop) / scale,
    );
  }
}

class _GridPainter extends CustomPainter {
  final double gridSize;
  const _GridPainter({this.gridSize = 20});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFEEEEEE)
      ..strokeWidth = 0.5;
    for (double x = 0; x <= size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) =>
      oldDelegate.gridSize != gridSize;
}

class _BoxSelectPainter extends CustomPainter {
  final Rect rect;
  const _BoxSelectPainter(this.rect);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(rect, Paint()..color = const Color(0x332196F3));
    canvas.drawRect(
        rect,
        Paint()
          ..color = const Color(0xFF2196F3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(_BoxSelectPainter oldDelegate) => oldDelegate.rect != rect;
}
