
import 'package:flutter/material.dart';
import 'catalog_item.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool isGridView = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text(
          'Catalog',
          style: textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isGridView = false;
                      });
                    },
                    color: !isGridView
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                    icon: const Icon(Icons.list),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isGridView = true;
                      });
                    },
                    color: isGridView
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                    icon: const Icon(Icons.grid_view),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isGridView
                  ? GridView.count(
                      crossAxisCount: 2,
                      children: sampleItems.map((item) {
                        return Card(
                          color: colorScheme.surfaceContainer,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item.icon,
                                size: 35,
                                color: colorScheme.primary,
                              ),
                              Text(
                                item.title,
                                style: textTheme.titleMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                              Text(
                                item.subtitle,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                '${item.price} SAR',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    )
                  : ListView.builder(
                      itemCount: sampleItems.length,
                      itemBuilder: (context, index) {
                        final item = sampleItems[index];

                        return Card(
                          color: colorScheme.surfaceContainer,
                          child: ListTile(
                            leading: Icon(
                              item.icon,
                              color: colorScheme.primary,
                            ),
                            title: Text(
                              item.title,
                              style: textTheme.titleMedium?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            subtitle: Text(
                              item.subtitle,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            trailing: Text(
                              '${item.price} SAR',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
