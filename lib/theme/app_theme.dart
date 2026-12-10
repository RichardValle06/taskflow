import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color primary = Color(0xFF2563EB);
  static const Color navy = Color(0xFF172E54);
  static const Color background = Color(0xFFF4F7FB);
  static const Color success = Color(0xFF059669);
  static const Color warning = Color(0xFFD97706);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        centerTitle: false,
        elevation: 0,
      ),
    );
  }
}
