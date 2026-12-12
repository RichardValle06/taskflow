import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => List<Task>.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  String? get error => _error;

  int get totalTasks => _tasks.length;

  int get completedTasks => _tasks.where((task) => task.completed).length;
  int get pendingTasks => totalTasks - completedTasks;
  Future<void> loadTasks() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _tasks = await _apiService.getTasks();
    } catch (e) {
      _error = 'No se pudieron cargar las tareas.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
