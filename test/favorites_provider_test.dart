import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskflow/providers/favorites_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('Guarda y recupera favoritos en otra instancia', () async {
    SharedPreferences.setMockInitialValues({});
    final first = FavoritesProvider();
    await first.load();
    expect(await first.toggle(7), isTrue);
    expect(first.contains(7), isTrue);
    first.dispose();
    final second = FavoritesProvider();
    await second.load();
    expect(second.contains(7), isTrue);
    expect(await second.toggle(7), isTrue);
    expect(second.contains(7), isFalse);
    second.dispose();
  });
}
