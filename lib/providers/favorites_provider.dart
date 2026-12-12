import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritesProvider extends ChangeNotifier {
  static const _key = 'favorite_task_ids';
  Set<int> _ids = {};
  bool _ready = false;
  bool _busy = false;
  String? _error;
  bool get ready => _ready;
  bool get busy => _busy;
  String? get error => _error;
  int get count => _ids.length;
  bool contains(int id) => _ids.contains(id);

  Future<void> load() async {
    if (_busy) return;
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      _ids = (prefs.getStringList(_key) ?? [])
          .map(int.tryParse)
          .whereType<int>()
          .toSet();
      _ready = true;
    } catch (_) {
      _error = 'No se pudieron leer los favoritos.';
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<bool> toggle(int id) async {
    if (!_ready || _busy) return false;
    final next = {..._ids};
    if (!next.add(id)) next.remove(id);
    _busy = true;
    _error = null;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = await prefs.setStringList(
        _key,
        next.map((value) => value.toString()).toList(),
      );
      if (!saved) throw StateError('No se guardaron los favoritos');
      _ids = next;
      return true;
    } catch (_) {
      _error = 'No se pudo guardar el favorito.';
      return false;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
