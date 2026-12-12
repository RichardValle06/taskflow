import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:taskflow/main.dart';
import 'package:taskflow/providers/task_provider.dart';

void main() {
  testWidgets('TaskFlow muestra correctamente el panel principal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TaskProvider(),
        child: const MyApp(),
      ),
    );

    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Panel de control'), findsOneWidget);
    expect(find.text('Total de tareas'), findsOneWidget);
    expect(find.text('Completadas'), findsOneWidget);
    expect(find.text('Pendientes'), findsOneWidget);
  });
}
