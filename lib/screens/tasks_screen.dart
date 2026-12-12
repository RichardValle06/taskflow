import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';
import '../widgets/favorite_button.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.tasks;
    return Scaffold(
      appBar: AppBar(title: const Text('Tareas')),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(provider.error!),
                  ElevatedButton(
                    onPressed: provider.loadTasks,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: tasks.length,
              itemBuilder: (_, index) => TaskTile(
                task: tasks[index],
                trailing: FavoriteButton(taskId: tasks[index].id),
              ),
            ),
    );
  }
}
