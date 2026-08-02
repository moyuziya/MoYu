import 'package:flutter/material.dart';

/// 对齐辅助线数据
class GuideLine {
  final bool isVertical; // true=竖线, false=横线
  final double position; // 画布坐标

  const GuideLine({required this.isVertical, required this.position});
}

/// 绘制对齐辅助线
class GuideLinesPainter extends CustomPainter {
  final List<GuideLine> lines;

  const GuideLinesPainter(this.lines);

  @override
  void paint(Canvas canvas, Size size) {
    if (lines.isEmpty) return;
    final paint = Paint()
      ..color = const Color(0xFFFF4081)
      ..strokeWidth = 1.0;

    for (final line in lines) {
      if (line.isVertical) {
        canvas.drawLine(Offset(line.position, 0),
            Offset(line.position, size.height), paint);
      } else {
        canvas.drawLine(
            Offset(0, line.position), Offset(size.width, line.position), paint);
      }
    }
  }

  @override
  bool shouldRepaint(GuideLinesPainter oldDelegate) =>
      oldDelegate.lines != lines;
}

/// 计算拖拽时的对齐辅助线和吸附偏移
class AlignmentHelper {
  static const double _snapThreshold = 5.0;

  /// 返回 (吸附后的位置, 激活的辅助线列表)
  static (Offset, List<GuideLine>) compute({
    required String draggingId,
    required Offset position,
    required Size size,
    required Map<String, ({Offset position, Size size})> others,
  }) {
    double dx = position.dx;
    double dy = position.dy;
    final lines = <GuideLine>[];

    // 当前组件的6条边
    final myLeft = dx;
    final myRight = dx + size.width;
    final myCenterX = dx + size.width / 2;
    final myTop = dy;
    final myBottom = dy + size.height;
    final myCenterY = dy + size.height / 2;

    double? snapX, snapY;

    for (final entry in others.entries) {
      if (entry.key == draggingId) continue;
      final o = entry.value;
      final oLeft = o.position.dx;
      final oRight = o.position.dx + o.size.width;
      final oCenterX = o.position.dx + o.size.width / 2;
      final oTop = o.position.dy;
      final oBottom = o.position.dy + o.size.height;
      final oCenterY = o.position.dy + o.size.height / 2;

      // 水平吸附（X轴）
      for (final pair in [
        (myLeft, oLeft),
        (myLeft, oRight),
        (myLeft, oCenterX),
        (myRight, oLeft),
        (myRight, oRight),
        (myRight, oCenterX),
        (myCenterX, oLeft),
        (myCenterX, oRight),
        (myCenterX, oCenterX),
      ]) {
        if ((pair.$1 - pair.$2).abs() < _snapThreshold) {
          final snapVal = pair.$2 - (pair.$1 - dx);
          if (snapX == null || (snapVal - dx).abs() < (snapX - dx).abs()) {
            snapX = snapVal;
            lines.removeWhere((l) => l.isVertical);
            lines.add(GuideLine(isVertical: true, position: pair.$2));
          }
        }
      }

      // 垂直吸附（Y轴）
      for (final pair in [
        (myTop, oTop),
        (myTop, oBottom),
        (myTop, oCenterY),
        (myBottom, oTop),
        (myBottom, oBottom),
        (myBottom, oCenterY),
        (myCenterY, oTop),
        (myCenterY, oBottom),
        (myCenterY, oCenterY),
      ]) {
        if ((pair.$1 - pair.$2).abs() < _snapThreshold) {
          final snapVal = pair.$2 - (pair.$1 - dy);
          if (snapY == null || (snapVal - dy).abs() < (snapY - dy).abs()) {
            snapY = snapVal;
            lines.removeWhere((l) => !l.isVertical);
            lines.add(GuideLine(isVertical: false, position: pair.$2));
          }
        }
      }
    }

    return (Offset(snapX ?? dx, snapY ?? dy), lines);
  }
}
