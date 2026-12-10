import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/main.dart';

void main() {
  testWidgets('TaskFlow muestra correctamente el panel principal', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('TaskFlow'), findsOneWidget);
    expect(find.text('Panel de control'), findsOneWidget);
    expect(find.text('Consulta y organiza tus actividades.'), findsOneWidget);
  });
}
