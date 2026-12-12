import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/models/task.dart';
import 'package:taskflow/models/user.dart';
import 'package:taskflow/providers/task_provider.dart';
import 'package:taskflow/services/api_service.dart';

class FakeApi extends ApiService {
  bool fail = false;
  @override
  Future<List<Task>> getTasks() async {
    if (fail) throw Exception('Sin conexion');
    return const [
      Task(id: 1, userId: 1, title: 'Revisar API', completed: false),
      Task(id: 2, userId: 1, title: 'Crear respaldo', completed: true),
    ];
  }

  @override
  Future<List<User>> getUsers() async => const [
    User(
      id: 1,
      name: 'Usuario de prueba',
      username: 'test',
      email: 'test@example.com',
      phone: '123',
      website: 'example.com',
    ),
  ];
}

void main() {
  test('Calcula indicadores y relaciona usuarios', () async {
    final provider = TaskProvider(apiService: FakeApi());
    await provider.loadTasks();
    await provider.loadUsers();
    expect(provider.totalTasks, 2);
    expect(provider.completedTasks, 1);
    expect(provider.pendingTasks, 1);
    expect(provider.userFor(1)?.name, 'Usuario de prueba');
    expect(provider.isLoading, isFalse);
    provider.dispose();
  });
  test('Controla un error y permite reintentar', () async {
    final api = FakeApi()..fail = true;
    final provider = TaskProvider(apiService: api);
    final loading = provider.loadTasks();
    expect(provider.isLoading, isTrue);
    await loading;
    expect(provider.error, isNotNull);
    expect(provider.isLoading, isFalse);
    api.fail = false;
    await provider.loadTasks();
    expect(provider.error, isNull);
    expect(provider.totalTasks, 2);
    provider.dispose();
  });
}
