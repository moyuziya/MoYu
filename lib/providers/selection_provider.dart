import 'package:flutter/widgets.dart';

/// 管理选中状态：单选 / 多选 / 框选
class SelectionProvider extends ChangeNotifier {
  final Set<String> _selectedIds = {};
  Rect? _selectionRect;      // 框选矩形（拖拽中）
  Offset? _selectionStart;   // 框选起点（画布坐标）

  Set<String> get selectedIds => Set.unmodifiable(_selectedIds);
  Rect? get selectionRect => _selectionRect;
  bool get hasSelection => _selectedIds.isNotEmpty;
  bool get isMultiSelect => _selectedIds.length > 1;

  // ── 单选 ──────────────────────────────────────────────

  void select(String id, {bool additive = false}) {
    if (!additive) _selectedIds.clear();
    _selectedIds.add(id);
    _selectionRect = null;
    notifyListeners();
  }

  void deselect(String id) {
    _selectedIds.remove(id);
    notifyListeners();
  }

  void clearSelection() {
    _selectedIds.clear();
    _selectionRect = null;
    notifyListeners();
  }

  bool isSelected(String id) => _selectedIds.contains(id);

  // ── 框选 ──────────────────────────────────────────────

  void startBoxSelect(Offset canvasPos) {
    _selectionStart = canvasPos;
    _selectionRect = Rect.fromLTWH(canvasPos.dx, canvasPos.dy, 0, 0);
    notifyListeners();
  }

  void updateBoxSelect(Offset canvasPos) {
    if (_selectionStart == null) return;
    _selectionRect = Rect.fromPoints(_selectionStart!, canvasPos);
    notifyListeners();
  }

  /// 框选结束，传入所有组件的 id+rect，计算相交的组件
  void endBoxSelect(Map<String, Rect> componentRects) {
    if (_selectionRect != null) {
      _selectedIds.clear();
      for (final entry in componentRects.entries) {
        if (_selectionRect!.overlaps(entry.value)) {
          _selectedIds.add(entry.key);
        }
      }
    }
    _selectionRect = null;
    _selectionStart = null;
    notifyListeners();
  }

  void cancelBoxSelect() {
    _selectionRect = null;
    _selectionStart = null;
    notifyListeners();
  }

  // ── 多选批量操作 ──────────────────────────────────────

  void selectAll(List<String> ids) {
    _selectedIds
      ..clear()
      ..addAll(ids);
    notifyListeners();
  }
}
