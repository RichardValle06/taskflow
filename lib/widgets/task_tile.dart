import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../theme/app_theme.dart';
import '../screens/task_detail_screen.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, this.trailing});
  final Task task;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(
          task.completed ? Icons.check_circle : Icons.schedule,
          color: task.completed ? AppTheme.success : AppTheme.warning,
        ),
        title: Text(task.title),
        subtitle: Text(task.completed ? 'Completada' : 'Pendiente'),
        trailing: trailing ?? const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => TaskDetailScreen(task: task)),
        ),
      ),
    );
  }
}
