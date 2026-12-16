
import 'package:flutter/material.dart';

import 'profile_screen.dart';
import 'catalog_screen.dart';
import 'registration_screen.dart';
import 'catalog_item.dart';
import 'app_drawer.dart';
import 'favorites_screen.dart';
import 'detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Application',
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: HomeScreen(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  // Lifted State: the parent owns the shared favorites list.
  final List<CatalogItem> favoriteItems = [];

  void _navigateTo(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void _toggleFavorite(CatalogItem item) {
    setState(() {
      if (favoriteItems.contains(item)) {
        favoriteItems.remove(item);
      } else {
        favoriteItems.add(item);
      }
    });
  }

  Future<void> _openDetail(CatalogItem item) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          item: item,
          isFavorite: favoriteItems.contains(item),
          onFavoriteChanged: () => _toggleFavorite(item),
        ),
      ),
    );

    if (result == true) {
      setState(() {
        favoriteItems.remove(item);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      ProfileScreen(
        drawer: _buildDrawer(),
      ),
      CatalogScreen(
        favoriteItems: favoriteItems,
        onFavoriteChanged: _toggleFavorite,
        onOpenDetail: _openDetail,
        onNavigate: _navigateTo,
        drawer: _buildDrawer(),
      ),
      RegistrationScreen(
        onNavigate: _navigateTo,
        drawer: _buildDrawer(),
      ),
      FavoritesScreen(
        favoriteItems: favoriteItems,
        onFavoriteChanged: _toggleFavorite,
        onOpenDetail: _openDetail,
        onNavigate: _navigateTo,
        drawer: _buildDrawer(),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: screens[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _navigateTo,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Catalog',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.app_registration),
            label: 'Register',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              label: Text('${favoriteItems.length}'),
              isLabelVisible: favoriteItems.isNotEmpty,
              child: const Icon(Icons.favorite),
            ),
            label: 'Favorites',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onToggleTheme,
        child: Icon(
          widget.isDarkMode ? Icons.light_mode : Icons.dark_mode,
        ),
      ),
    );
  }

  AppDrawer _buildDrawer() {
    return AppDrawer(
      currentIndex: selectedIndex,
      onNavigate: _navigateTo,
      favoriteCount: favoriteItems.length,
    );
  }
}
