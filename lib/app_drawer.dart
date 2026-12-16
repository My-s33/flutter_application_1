
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onNavigate;
  final int favoriteCount;

  const AppDrawer({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
    this.favoriteCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.local_cafe,
                  color: Colors.white,
                  size: 45,
                ),
                SizedBox(height: 10),
                Text(
                  'Cafe Ghyouf',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Coffee • Food • Desserts',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          _buildItem(
            context,
            icon: Icons.home,
            title: 'Home',
            index: 0,
          ),

          _buildItem(
            context,
            icon: Icons.person,
            title: 'Profile',
            index: 1,
          ),

          _buildItem(
            context,
            icon: Icons.shopping_bag,
            title: 'Catalog',
            index: 2,
          ),

          _buildItem(
            context,
            icon: Icons.app_registration,
            title: 'Registration',
            index: 3,
          ),

          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favorites'),
            trailing: favoriteCount > 0
                ? CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.red,
                    child: Text(
                      '$favoriteCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  )
                : null,
            selected: currentIndex == 4,
            onTap: () {
              Navigator.pop(context);
              onNavigate(4);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int index,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: currentIndex == index,
      onTap: () {
        Navigator.pop(context);
        onNavigate(index);
      },
    );
  }
}
