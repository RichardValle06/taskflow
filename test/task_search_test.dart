import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:taskflow/providers/favorites_provider.dart';
import 'package:taskflow/providers/task_provider.dart';
import 'package:taskflow/screens/tasks_screen.dart';

import 'task_provider_test.dart' show FakeApi;

void main() {
  testWidgets('Valida el formulario y filtra tareas por titulo', (
    tester,
  ) async {
    final tasks = TaskProvider(apiService: FakeApi());
    final favorites = FavoritesProvider();
    await tasks.loadTasks();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: tasks),
          ChangeNotifierProvider.value(value: favorites),
        ],
        child: const MaterialApp(home: TasksScreen()),
      ),
    );
    expect(find.text('Revisar API'), findsOneWidget);
    expect(find.text('Crear respaldo'), findsOneWidget);
    await tester.tap(find.text('Buscar'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresa un texto para buscar'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'API');
    await tester.tap(find.text('Buscar'));
    await tester.pumpAndSettle();
    expect(find.text('Revisar API'), findsOneWidget);
    expect(find.text('Crear respaldo'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    tasks.dispose();
    favorites.dispose();
  });
}
