
import 'package:flutter/material.dart';
import 'catalog_item.dart';
import 'app_drawer.dart';

class FavoritesScreen extends StatelessWidget {
  final List<CatalogItem> favoriteItems;
  final Function(CatalogItem) onFavoriteChanged;
  final Function(CatalogItem) onOpenDetail;
  final Function(int) onNavigate;
  final AppDrawer drawer;

  const FavoritesScreen({
    super.key,
    required this.favoriteItems,
    required this.onFavoriteChanged,
    required this.onOpenDetail,
    required this.onNavigate,
    required this.drawer,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: drawer,
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: SafeArea(
        child: favoriteItems.isEmpty
            ? const Center(
                child: Text('No favorite items yet'),
              )
            : ListView.builder(
                itemCount: favoriteItems.length,
                itemBuilder: (context, index) {
                  final item = favoriteItems[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: Icon(item.icon),
                      title: Text(item.title),
                      subtitle: Text(
                        '${item.price.toStringAsFixed(0)} SAR',
                      ),
                      onTap: () => onOpenDetail(item),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.favorite,
                          color: Colors.red,
                        ),
                        onPressed: () => onFavoriteChanged(item),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
