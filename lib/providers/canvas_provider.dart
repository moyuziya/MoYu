import 'dart:ui';
import 'package:flutter/foundation.dart';
import '../models/component_model.dart';
import '../models/page_model.dart';
import '../services/component_factory.dart';

/// 管理当前页画布的组件 CRUD、撤销/重做、缩放
class CanvasProvider extends ChangeNotifier {
  PageModel? _page;
  String? _selectedId;
  double _scale = 1.0;
  Offset _offset = Offset.zero;

  final List<List<ComponentModel>> _undoStack = [];
  final List<List<ComponentModel>> _redoStack = [];

  // ── Getters ───────────────────────────────────────────

  PageModel? get page => _page;
  CanvasConfig? get canvasConfig => _page?.canvas;

  List<ComponentModel> get components {
    if (_page == null) return const [];
    return List.unmodifiable(
        [..._page!.components]..sort((a, b) => a.zIndex.compareTo(b.zIndex)));
  }

  String? get selectedId => _selectedId;

  ComponentModel? get selectedComponent {
    if (_selectedId == null || _page == null) return null;
    try {
      return _page!.components.firstWhere((c) => c.id == _selectedId);
    } catch (_) {
      return null;
    }
  }

  double get scale => _scale;
  Offset get offset => _offset;
  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;

  // ── 页面切换 ──────────────────────────────────────────

  void setPage(PageModel page) {
    _page = page;
    _selectedId = null;
    _undoStack.clear();
    _redoStack.clear();
    notifyListeners();
  }

  // ── 组件操作 ──────────────────────────────────────────

  void addComponent(String type, {Offset? position}) {
    if (_page == null) return;
    _saveUndo();
    final component = ComponentFactory.create(type, position: position);
    component.zIndex = _page!.components.isEmpty
        ? 0
        : _page!.components
                .map((c) => c.zIndex)
                .reduce((a, b) => a > b ? a : b) +
            1;
    _page!.components.add(component);
    _selectedId = component.id;
    notifyListeners();
  }

  void removeComponent(String id) {
    if (_page == null) return;
    _saveUndo();
    _page!.components.removeWhere((c) => c.id == id);
    if (_selectedId == id) _selectedId = null;
    notifyListeners();
  }

  void removeComponents(Set<String> ids) {
    if (_page == null) return;
    _saveUndo();
    _page!.components.removeWhere((c) => ids.contains(c.id));
    if (ids.contains(_selectedId)) _selectedId = null;
    notifyListeners();
  }

  void moveComponent(String id, Offset newPosition) {
    if (_page == null) return;
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final snapped = _snapToGrid(newPosition);
    _page!.components[idx].position = snapped;
    notifyListeners();
  }

  void resizeComponent(String id, Size newSize) {
    if (_page == null) return;
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    _page!.components[idx].size = Size(
      newSize.width.clamp(20.0, double.infinity),
      newSize.height.clamp(20.0, double.infinity),
    );
    notifyListeners();
  }

  /// 通过8个控制点缩放组件
  void resizeWithHandle(String id, ResizeHandle handle, Offset delta) {
    if (_page == null) return;
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final comp = _page!.components[idx];
    var pos = comp.position;
    var w = comp.size.width;
    var h = comp.size.height;
    final d = delta / _scale;

    switch (handle) {
      case ResizeHandle.topLeft:
        pos = Offset(pos.dx + d.dx, pos.dy + d.dy);
        w -= d.dx;
        h -= d.dy;
      case ResizeHandle.topCenter:
        pos = Offset(pos.dx, pos.dy + d.dy);
        h -= d.dy;
      case ResizeHandle.topRight:
        pos = Offset(pos.dx, pos.dy + d.dy);
        w += d.dx;
        h -= d.dy;
      case ResizeHandle.middleLeft:
        pos = Offset(pos.dx + d.dx, pos.dy);
        w -= d.dx;
      case ResizeHandle.middleRight:
        w += d.dx;
      case ResizeHandle.bottomLeft:
        pos = Offset(pos.dx + d.dx, pos.dy);
        w -= d.dx;
        h += d.dy;
      case ResizeHandle.bottomCenter:
        h += d.dy;
      case ResizeHandle.bottomRight:
        w += d.dx;
        h += d.dy;
    }

    if (w < 20) {
      if (handle.isLeft) pos = Offset(pos.dx - (20 - w), pos.dy);
      w = 20;
    }
    if (h < 20) {
      if (handle.isTop) pos = Offset(pos.dx, pos.dy - (20 - h));
      h = 20;
    }

    comp.position = pos;
    comp.size = Size(w, h);
    notifyListeners();
  }

  void updateComponentProperty(String id, String key, dynamic value) {
    if (_page == null) return;
    _saveUndo();
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final comp = _page!.components[idx];
    final props = comp.propertiesToJson();
    props[key] = value;
    comp.propertiesFromJson(props);
    notifyListeners();
  }

  void updateComponentInteractions(String id, List<dynamic> interactions) {
    if (_page == null) return;
    _saveUndo();
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    _page!.components[idx].interactions =
        interactions.map((e) => e as dynamic).toList().cast();
    notifyListeners();
  }

  void selectComponent(String? id) {
    _selectedId = id;
    notifyListeners();
  }

  void bringToFront(String id) {
    if (_page == null) return;
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final maxZ =
        _page!.components.map((c) => c.zIndex).reduce((a, b) => a > b ? a : b);
    _page!.components[idx].zIndex = maxZ + 1;
    notifyListeners();
  }

  void sendToBack(String id) {
    if (_page == null) return;
    final idx = _page!.components.indexWhere((c) => c.id == id);
    if (idx == -1) return;
    final minZ =
        _page!.components.map((c) => c.zIndex).reduce((a, b) => a < b ? a : b);
    _page!.components[idx].zIndex = minZ - 1;
    notifyListeners();
  }

  // ── 画布配置 ──────────────────────────────────────────

  void setScale(double scale) {
    _scale = scale.clamp(0.1, 4.0);
    notifyListeners();
  }

  void setOffset(Offset offset) {
    _offset = offset;
    notifyListeners();
  }

  void updateCanvasConfig(
      {double? width,
      double? height,
      String? backgroundColor,
      bool? snapToGrid,
      double? gridSize}) {
    if (_page == null) return;
    if (width != null) _page!.canvas.width = width;
    if (height != null) _page!.canvas.height = height;
    if (backgroundColor != null) {
      _page!.canvas.backgroundColor = backgroundColor;
    }
    if (snapToGrid != null) _page!.canvas.snapToGrid = snapToGrid;
    if (gridSize != null) _page!.canvas.gridSize = gridSize;
    notifyListeners();
  }

  // ── 撤销/重做 ─────────────────────────────────────────

  void _saveUndo() {
    if (_page == null) return;
    _undoStack.add(_page!.components.map((c) => c.copyWith()).toList());
    _redoStack.clear();
    if (_undoStack.length > 50) _undoStack.removeAt(0);
  }

  void undo() {
    if (_undoStack.isEmpty || _page == null) return;
    _redoStack.add(_page!.components.map((c) => c.copyWith()).toList());
    _page!.components
      ..clear()
      ..addAll(_undoStack.removeLast());
    _selectedId = null;
    notifyListeners();
  }

  void redo() {
    if (_redoStack.isEmpty || _page == null) return;
    _undoStack.add(_page!.components.map((c) => c.copyWith()).toList());
    _page!.components
      ..clear()
      ..addAll(_redoStack.removeLast());
    _selectedId = null;
    notifyListeners();
  }

  // ── 吸附网格 ──────────────────────────────────────────

  Offset _snapToGrid(Offset pos) {
    final config = _page?.canvas;
    if (config == null || !config.snapToGrid) return pos;
    final g = config.gridSize;
    return Offset((pos.dx / g).round() * g, (pos.dy / g).round() * g);
  }
}

/// 8个缩放控制点
enum ResizeHandle {
  topLeft,
  topCenter,
  topRight,
  middleLeft,
  middleRight,
  bottomLeft,
  bottomCenter,
  bottomRight;

  bool get isLeft =>
      this == topLeft || this == middleLeft || this == bottomLeft;
  bool get isTop => this == topLeft || this == topCenter || this == topRight;
}
