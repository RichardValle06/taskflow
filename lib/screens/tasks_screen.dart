import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';
import '../widgets/favorite_button.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});
  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  String _query = '';
  String _filter = 'Todas';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    if (_formKey.currentState!.validate()) {
      setState(() => _query = _controller.text.trim().toLowerCase());
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.tasks.where((task) {
      final matchStatus =
          _filter == 'Todas' ||
          (_filter == 'Completadas' && task.completed) ||
          (_filter == 'Pendientes' && !task.completed);
      return matchStatus && task.title.toLowerCase().contains(_query);
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tareas'),
        actions: [
          IconButton(
            onPressed: provider.isLoading ? null : provider.loadTasks,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar tareas',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Form(
              key: _formKey,
              child: TextFormField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onFieldSubmitted: (_) => _search(),
                decoration: InputDecoration(
                  labelText: 'Buscar tarea',
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    tooltip: 'Limpiar busqueda',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _formKey.currentState?.reset();
                      _controller.clear();
                      setState(() => _query = '');
                    },
                  ),
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Ingresa un texto para buscar';
                  if (text.length < 2) return 'Escribe al menos 2 caracteres';
                  return null;
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    value: _filter,
                    isExpanded: true,
                    items: ['Todas', 'Pendientes', 'Completadas']
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => _filter = value);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(onPressed: _search, child: const Text('Buscar')),
              ],
            ),
          ),
          if (!provider.isLoading && provider.error == null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text('${tasks.length} resultados'),
            ),
          Expanded(
            child: provider.isLoading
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
                : tasks.isEmpty
                ? const Center(child: Text('No se encontraron tareas.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: tasks.length,
                    itemBuilder: (_, index) => TaskTile(
                      task: tasks[index],
                      trailing: FavoriteButton(taskId: tasks[index].id),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
