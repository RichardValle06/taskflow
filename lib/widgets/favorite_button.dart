import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.taskId});
  final int taskId;
  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>();
    final selected = favorites.contains(taskId);
    return IconButton(
      tooltip: selected ? 'Quitar de favoritos' : 'Agregar a favoritos',
      icon: Icon(
        selected ? Icons.star : Icons.star_border,
        color: selected ? Colors.amber.shade800 : null,
      ),
      onPressed: !favorites.ready || favorites.busy
          ? null
          : () async {
              final saved = await favorites.toggle(taskId);
              if (!context.mounted) return;
              if (!saved) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('No se pudo guardar el favorito.'),
                  ),
                );
              }
            },
    );
  }
}
