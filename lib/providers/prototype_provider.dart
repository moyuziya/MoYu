import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/prototype_model.dart';
import '../models/page_model.dart';
import '../models/ai_context_model.dart';
import '../services/storage_service.dart';
import 'canvas_provider.dart';

/// 管理整个原型：页面列表、当前页、预览模式、AI上下文
class PrototypeProvider extends ChangeNotifier {
  PrototypeModel _prototype = PrototypeModel(id: const Uuid().v4());
  String _currentPageId = '';
  bool _isPreviewMode = false;
  final List<String> _previewHistory = [];

  PrototypeModel get prototype => _prototype;
  List<PageModel> get pages => _prototype.pages;
  bool get isPreviewMode => _isPreviewMode;
  List<String> get previewHistory => _previewHistory;

  String get currentPageId =>
      _currentPageId.isEmpty ? _prototype.startPageId : _currentPageId;

  PageModel? get currentPage {
    final id = currentPageId;
    try {
      return _prototype.pages.firstWhere((p) => p.id == id);
    } catch (_) {
      return _prototype.pages.isEmpty ? null : _prototype.pages.first;
    }
  }

  // ── 页面管理 ──────────────────────────────────────────

  void addPage() {
    final page = PageModel(
      id: const Uuid().v4(),
      name: '页面 ${_prototype.pages.length + 1}',
      order: _prototype.pages.length,
    );
    _prototype.pages.add(page);
    switchPage(page.id);
  }

  void removePage(String pageId) {
    if (_prototype.pages.length <= 1) return;
    _prototype.pages.removeWhere((p) => p.id == pageId);
    if (currentPageId == pageId) {
      switchPage(_prototype.pages.first.id);
    } else {
      notifyListeners();
    }
  }

  void renamePage(String pageId, String name) {
    final idx = _prototype.pages.indexWhere((p) => p.id == pageId);
    if (idx == -1) return;
    _prototype.pages[idx].name = name;
    notifyListeners();
  }

  void switchPage(String pageId, {CanvasProvider? canvasProvider}) {
    _currentPageId = pageId;
    final page = currentPage;
    if (page != null) canvasProvider?.setPage(page);
    notifyListeners();
  }

  void reorderPages(int oldIndex, int newIndex) {
    final page = _prototype.pages.removeAt(oldIndex);
    _prototype.pages.insert(newIndex, page);
    for (var i = 0; i < _prototype.pages.length; i++) {
      _prototype.pages[i].order = i;
    }
    notifyListeners();
  }

  // ── 原型元数据 ────────────────────────────────────────

  void updateName(String name) {
    _prototype.name = name;
    notifyListeners();
  }

  void updateDescription(String desc) {
    _prototype.description = desc;
    notifyListeners();
  }

  void updateAiContext(AiContextModel ctx) {
    _prototype.aiContext = ctx;
    notifyListeners();
  }

  // ── 预览模式 ──────────────────────────────────────────

  void enterPreview() {
    _isPreviewMode = true;
    _previewHistory.clear();
    _previewHistory.add(_prototype.startPageId);
    notifyListeners();
  }

  void exitPreview() {
    _isPreviewMode = false;
    _previewHistory.clear();
    notifyListeners();
  }

  void navigatePreview(String pageId) {
    _previewHistory.add(pageId);
    notifyListeners();
  }

  void previewGoBack() {
    if (_previewHistory.length > 1) {
      _previewHistory.removeLast();
      notifyListeners();
    }
  }

  String get currentPreviewPageId =>
      _previewHistory.isEmpty ? _prototype.startPageId : _previewHistory.last;

  bool get canPreviewGoBack => _previewHistory.length > 1;

  // ── 存储 ──────────────────────────────────────────────

  Future<void> save() async {
    _prototype.updatedAt = DateTime.now();
    await StorageService.save(_prototype);
  }

  Future<void> load(CanvasProvider canvasProvider) async {
    final loaded = await StorageService.load();
    if (loaded != null) {
      _prototype = loaded;
      _currentPageId = loaded.startPageId;
      final page = currentPage;
      if (page != null) canvasProvider.setPage(page);
      notifyListeners();
    }
  }

  void newPrototype(CanvasProvider canvasProvider) {
    _prototype = PrototypeModel(id: const Uuid().v4());
    _currentPageId = _prototype.startPageId;
    final page = currentPage;
    if (page != null) canvasProvider.setPage(page);
    notifyListeners();
  }

  void loadFromJson(String jsonStr, CanvasProvider canvasProvider) {
    final loaded = StorageService.importFromString(jsonStr);
    if (loaded != null) {
      _prototype = loaded;
      _currentPageId = loaded.startPageId;
      final page = currentPage;
      if (page != null) canvasProvider.setPage(page);
      notifyListeners();
    }
  }

  String exportJson() => StorageService.export(_prototype);
}
