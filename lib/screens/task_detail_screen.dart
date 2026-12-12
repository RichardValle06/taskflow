import '../widgets/favorite_button.dart';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/task_provider.dart';
import '../theme/app_theme.dart';

class TaskDetailScreen extends StatelessWidget {
  const TaskDetailScreen({super.key, required this.task});
  final Task task;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final user = provider.userFor(task.userId);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de tarea'),
        actions: [FavoriteButton(taskId: task.id)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Tarea #${task.id}',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 12),
          Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(
                task.completed ? Icons.check_circle : Icons.schedule,
                color: task.completed ? AppTheme.success : AppTheme.warning,
              ),
              title: const Text('Estado'),
              subtitle: Text(task.completed ? 'Completada' : 'Pendiente'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Responsable'),
              subtitle: Text(
                provider.isLoadingUsers
                    ? 'Cargando usuario...'
                    : user?.name ?? 'Usuario #${task.userId}',
              ),
            ),
          ),
          if (user != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.email),
                title: const Text('Correo'),
                subtitle: Text(user.email),
              ),
            ),
          if (provider.usersError != null)
            OutlinedButton(
              onPressed: provider.loadUsers,
              child: const Text('Reintentar usuarios'),
            ),
          const SizedBox(height: 16),
          const Text(
            'Informacion de demostracion obtenida de JSONPlaceholder.',
          ),
        ],
      ),
    );
  }
}
