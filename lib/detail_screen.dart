
import 'package:flutter/material.dart';
import 'catalog_item.dart';
import 'favorites_model.dart';

class DetailScreen extends StatelessWidget {
  final CatalogItem item;
  final FavoritesModel model;

  const DetailScreen({
    super.key,
    required this.item,
    required this.model,
  });

  Future<void> _confirmRemove(BuildContext context) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove Item?'),
        content: Text('Do you want to remove ${item.title}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (context.mounted) {
      Navigator.pop(context, result ?? false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Item Details'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(item.icon, size: 100, color: colors.primary),
              const SizedBox(height: 20),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 15),
              Text(
                'Price: ${item.price.toStringAsFixed(0)} SAR',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 25),

              ListenableBuilder(
                listenable: model,
                builder: (context, child) {
                  final isFavorite = model.isFavorite(item);

                  return FilledButton.icon(
                    onPressed: () {
                      model.toggleFavorite(item);
                    },
                    icon: Icon(
                      isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                    ),
                    label: Text(
                      isFavorite
                          ? 'Remove from Favorites'
                          : 'Add to Favorites',
                    ),
                  );
                },
              ),

              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () => _confirmRemove(context),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Delete Item'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
