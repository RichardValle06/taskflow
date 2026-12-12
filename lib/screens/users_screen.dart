import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/task_provider.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final users = provider.users;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Usuarios'),
        actions: [
          IconButton(
            onPressed: provider.isLoadingUsers ? null : provider.loadUsers,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar usuarios',
          ),
        ],
      ),
      body: provider.isLoadingUsers
          ? const Center(child: CircularProgressIndicator())
          : provider.usersError != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(provider.usersError!),
                  ElevatedButton(
                    onPressed: provider.loadUsers,
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            )
          : users.isEmpty
          ? const Center(child: Text('No hay usuarios disponibles.'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        user.name.isEmpty ? '?' : user.name[0].toUpperCase(),
                      ),
                    ),
                    title: Text(user.name),
                    subtitle: Text(user.email),
                    trailing: const Icon(Icons.info_outline),
                    onTap: () => showDialog<void>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(user.name),
                        content: Text(
                          'Usuario: ${user.username}\nCorreo: ${user.email}\nTelefono: ${user.phone}\nWeb: ${user.website}',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cerrar'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
