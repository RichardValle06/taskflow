import 'package:material_ui/material_ui.dart';

import 'home_screen.dart';
import 'tasks_screen.dart';
import 'users_screen.dart';
import 'favorites_screen.dart';

class TaskShell extends StatefulWidget {
  const TaskShell({super.key});
  @override
  State<TaskShell> createState() => _TaskShellState();
}

class _TaskShellState extends State<TaskShell> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          HomeScreen(),
          TasksScreen(),
          FavoritesScreen(),
          UsersScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Inicio',
          ),
          NavigationDestination(icon: Icon(Icons.list_alt), label: 'Tareas'),
          NavigationDestination(
            icon: Icon(Icons.star_border),
            label: 'Favoritos',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Usuarios',
          ),
        ],
      ),
    );
  }
}
