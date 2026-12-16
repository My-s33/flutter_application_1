
import 'package:flutter/material.dart';
import 'catalog_item.dart';
import 'app_drawer.dart';
import 'favorites_model.dart';

class CatalogScreen extends StatefulWidget {
  final FavoritesModel model;
  final Function(CatalogItem) onOpenDetail;
  final Function(int) onNavigate;
  final AppDrawer drawer;

  const CatalogScreen({
    super.key,
    required this.model,
    required this.onOpenDetail,
    required this.onNavigate,
    required this.drawer,
  });

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool isGridView = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: widget.drawer,
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: 'List View',
            onPressed: () {
              setState(() => isGridView = false);
            },
            icon: const Icon(Icons.list),
          ),
          IconButton(
            tooltip: 'Grid View',
            onPressed: () {
              setState(() => isGridView = true);
            },
            icon: const Icon(Icons.grid_view),
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.model,
          builder: (context, child) {
            return isGridView
                ? GridView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: sampleItems.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.9,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final item = sampleItems[index];
                      return _buildGridItem(item);
                    },
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: sampleItems.length,
                    itemBuilder: (context, index) {
                      final item = sampleItems[index];
                      return _buildListItem(item);
                    },
                  );
          },
        ),
      ),
    );
  }

  Widget _buildListItem(CatalogItem item) {
    final isFavorite = widget.model.isFavorite(item);

    return Card(
      child: ListTile(
        leading: Icon(item.icon, size: 30),
        title: Text(item.title),
        subtitle: Text(item.subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${item.price.toStringAsFixed(0)} SAR'),
            IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? Colors.red : null,
              ),
              onPressed: () {
                widget.model.toggleFavorite(item);
              },
            ),
          ],
        ),
        onTap: () => widget.onOpenDetail(item),
      ),
    );
  }

  Widget _buildGridItem(CatalogItem item) {
    final isFavorite = widget.model.isFavorite(item);

    return Card(
      child: InkWell(
        onTap: () => widget.onOpenDetail(item),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 40),
              const SizedBox(height: 8),
              Text(
                item.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              Text('${item.price.toStringAsFixed(0)} SAR'),
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  widget.model.toggleFavorite(item);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
