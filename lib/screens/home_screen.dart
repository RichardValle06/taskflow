import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final favorites = context.watch<FavoritesProvider>();

    final progress = provider.totalTasks == 0
        ? 0.0
        : provider.completedTasks / provider.totalTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow'),
        actions: [
          IconButton(
            tooltip: 'Actualizar tareas',
            onPressed: provider.isLoading ? null : () => provider.loadTasks(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Panel de control',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Consulta y organiza tus actividades.'),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.star, color: AppTheme.warning),
              title: const Text('Favoritos guardados'),
              subtitle: Text(
                favorites.ready
                    ? 'Disponibles en la pestaña Favoritos'
                    : (favorites.error ?? 'Cargando preferencias'),
              ),
              trailing: Text(favorites.ready ? '${favorites.count}' : '—'),
            ),
          ),
          const SizedBox(height: 12),
          if (provider.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (provider.error != null) ...[
            const Icon(Icons.cloud_off, size: 48),
            const SizedBox(height: 12),
            Text(provider.error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => provider.loadTasks(),
              child: const Text('Reintentar'),
            ),
          ] else ...[
            Card(
              color: AppTheme.navy,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total de tareas',
                      style: TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${provider.totalTasks}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.check_circle,
                  color: AppTheme.success,
                ),
                title: const Text('Completadas'),
                trailing: Text(
                  '${provider.completedTasks}',
                  style: const TextStyle(fontSize: 22),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.schedule, color: AppTheme.warning),
                title: const Text('Pendientes'),
                trailing: Text(
                  '${provider.pendingTasks}',
                  style: const TextStyle(fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Progreso de actividades',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            LinearProgressIndicator(value: progress, minHeight: 10),
            const SizedBox(height: 8),
            Text(
              '${(progress * 100).toStringAsFixed(1)}% completado',
              textAlign: TextAlign.right,
            ),
            const SizedBox(height: 24),
            const ListTile(
              leading: Icon(Icons.cloud_done),
              title: Text('Fuente de informacion'),
              subtitle: Text('JSONPlaceholder API REST'),
            ),
          ],
        ],
      ),
    );
  }
}
