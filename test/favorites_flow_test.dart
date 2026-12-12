import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow/main.dart';
import 'package:taskflow/providers/favorites_provider.dart';
import 'package:taskflow/providers/task_provider.dart';

import 'task_provider_test.dart' show FakeApi;

void main() {
  testWidgets('Un favorito aparece en su pantalla y se puede eliminar', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final tasks = TaskProvider(apiService: FakeApi());
    final favorites = FavoritesProvider();
    await tasks.loadTasks();
    await tasks.loadUsers();
    await favorites.load();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: tasks),
          ChangeNotifierProvider.value(value: favorites),
        ],
        child: const MyApp(),
      ),
    );
    await tester.tap(find.widgetWithText(NavigationDestination, 'Tareas'));
    await tester.pumpAndSettle();
    expect(find.text('Revisar API'), findsOneWidget);
    await tester.tap(find.byTooltip('Agregar a favoritos').first);
    await tester.pumpAndSettle();
    expect(favorites.contains(1), isTrue);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Revisar API'), findsOneWidget);
    expect(find.text('Crear respaldo'), findsNothing);
    await tester.tap(find.byTooltip('Quitar de favoritos'));
    await tester.pumpAndSettle();
    expect(favorites.count, 0);
    expect(find.text('Todavia no tienes tareas favoritas.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    favorites.dispose();
    tasks.dispose();
  });
}
