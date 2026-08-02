import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/canvas_provider.dart';

/// 选中组件时显示的8个缩放控制点（避免与 Flutter 内置 SelectionOverlay 冲突）
class ResizeOverlay extends StatelessWidget {
  final String componentId;
  final double left;
  final double top;
  final double width;
  final double height;

  const ResizeOverlay({
    super.key,
    required this.componentId,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left - 1,
      top: top - 1,
      width: width + 2,
      height: height + 2,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border:
                      Border.all(color: const Color(0xFF2196F3), width: 1.5),
                ),
              ),
            ),
          ),
          ..._buildHandles(context),
        ],
      ),
    );
  }

  List<Widget> _buildHandles(BuildContext context) {
    return [
      _Handle(
          handle: ResizeHandle.topLeft,
          left: -4,
          top: -4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.topCenter,
          left: width / 2 - 4,
          top: -4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.topRight,
          left: width - 4,
          top: -4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.middleLeft,
          left: -4,
          top: height / 2 - 4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.middleRight,
          left: width - 4,
          top: height / 2 - 4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.bottomLeft,
          left: -4,
          top: height - 4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.bottomCenter,
          left: width / 2 - 4,
          top: height - 4,
          componentId: componentId),
      _Handle(
          handle: ResizeHandle.bottomRight,
          left: width - 4,
          top: height - 4,
          componentId: componentId),
    ];
  }
}

class _Handle extends StatefulWidget {
  final ResizeHandle handle;
  final double left;
  final double top;
  final String componentId;

  const _Handle({
    required this.handle,
    required this.left,
    required this.top,
    required this.componentId,
  });

  @override
  State<_Handle> createState() => _HandleState();
}

class _HandleState extends State<_Handle> {
  Offset? _lastPos;

  MouseCursor get _cursor {
    switch (widget.handle) {
      case ResizeHandle.topLeft:
      case ResizeHandle.bottomRight:
        return SystemMouseCursors.resizeUpLeftDownRight;
      case ResizeHandle.topRight:
      case ResizeHandle.bottomLeft:
        return SystemMouseCursors.resizeUpRightDownLeft;
      case ResizeHandle.topCenter:
      case ResizeHandle.bottomCenter:
        return SystemMouseCursors.resizeUpDown;
      case ResizeHandle.middleLeft:
      case ResizeHandle.middleRight:
        return SystemMouseCursors.resizeLeftRight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: widget.left,
      top: widget.top,
      child: MouseRegion(
        cursor: _cursor,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onPanStart: (d) => _lastPos = d.globalPosition,
          onPanUpdate: (d) {
            if (_lastPos == null) return;
            final delta = d.globalPosition - _lastPos!;
            _lastPos = d.globalPosition;
            context.read<CanvasProvider>().resizeWithHandle(
                  widget.componentId,
                  widget.handle,
                  delta,
                );
          },
          onPanEnd: (_) => _lastPos = null,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF2196F3), width: 1.5),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
      ),
    );
  }
}
