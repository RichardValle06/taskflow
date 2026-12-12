import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:taskflow/main.dart';
import 'package:taskflow/providers/task_provider.dart';
import 'package:taskflow/providers/favorites_provider.dart';

void main() {
  testWidgets('TaskFlow muestra el panel principal y permite navegar', (
    tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => TaskProvider()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ],
        child: const MyApp(),
      ),
    );
    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Panel de control'), findsOneWidget);
    expect(find.text('Total de tareas'), findsOneWidget);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Usuarios'));
    await tester.pumpAndSettle();
    expect(find.text('No hay usuarios disponibles.'), findsOneWidget);
  });
}
