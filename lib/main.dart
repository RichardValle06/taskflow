import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/task_provider.dart';
import 'screens/task_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider()
        ..loadTasks()
        ..loadUsers(),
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
