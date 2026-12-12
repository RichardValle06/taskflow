import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/task_provider.dart';
import 'screens/task_shell.dart';
import 'theme/app_theme.dart';
import 'providers/favorites_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TaskProvider()
            ..loadTasks()
            ..loadUsers(),
        ),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()..load()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const TaskShell(),
    );
  }
}
