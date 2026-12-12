import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';
import '../widgets/favorite_button.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final provider = context.watch<TaskProvider>();
    final tasks = provider.tasks
        .where((task) => favorites.contains(task.id))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: (!favorites.ready && favorites.busy) || provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : !favorites.ready
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(favorites.error ?? 'Favoritos no disponibles.'),
                  ElevatedButton(
                    onPressed: favorites.load,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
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
          : tasks.isEmpty
          ? const Center(child: Text('Todavia no tienes tareas favoritas.'))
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
