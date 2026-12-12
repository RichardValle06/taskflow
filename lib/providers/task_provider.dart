import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier {
  TaskProvider({ApiService? apiService})
    : _apiService = apiService ?? ApiService();
  final ApiService _apiService;
  List<Task> _tasks = [];
  List<User> _users = [];
  bool _isLoading = false;
  bool _isLoadingUsers = false;
  String? _error;
  String? _usersError;

  List<Task> get tasks => List<Task>.unmodifiable(_tasks);
  List<User> get users => List<User>.unmodifiable(_users);
  bool get isLoading => _isLoading;
  bool get isLoadingUsers => _isLoadingUsers;
  String? get error => _error;
  String? get usersError => _usersError;
  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((task) => task.completed).length;
  int get pendingTasks => totalTasks - completedTasks;

  User? userFor(int id) {
    for (final user in _users) {
      if (user.id == id) return user;
    }
    return null;
  }

  Future<void> loadTasks() async {
    if (_isLoading) return;
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _tasks = await _apiService.getTasks();
    } catch (_) {
      _error = 'No se pudieron cargar las tareas.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUsers() async {
    if (_isLoadingUsers) return;
    _isLoadingUsers = true;
    _usersError = null;
    notifyListeners();
    try {
      _users = await _apiService.getUsers();
    } catch (_) {
      _usersError = 'No se pudieron cargar los usuarios.';
    } finally {
      _isLoadingUsers = false;
      notifyListeners();
    }
  }
}
