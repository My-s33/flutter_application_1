import 'package:flutter/material.dart';

import 'profile_screen.dart';
import 'catalog_screen.dart';
import 'registration_screen.dart';
import 'catalog_item.dart';
import 'app_drawer.dart';
import 'favorites_screen.dart';
import 'detail_screen.dart';
import 'favorites_model.dart';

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
      title: 'Café Ghyouf',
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

  late final FavoritesModel favoritesModel = FavoritesModel();

  void _navigateTo(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Future<void> _openDetail(CatalogItem item) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          item: item,
          model: favoritesModel,
        ),
      ),
    );

    if (result == true) {
      favoritesModel.removeFavorite(item);
    }
  }

  @override
  void dispose() {
    favoritesModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: favoritesModel,
      builder: (context, child) {
        final screens = [
          _HomePage(
            drawer: _buildDrawer(),
            onNavigate: _navigateTo,
          ),
          ProfileScreen(
            drawer: _buildDrawer(),
          ),
          CatalogScreen(
            model: favoritesModel,
            onOpenDetail: _openDetail,
            onNavigate: _navigateTo,
            drawer: _buildDrawer(),
          ),
          RegistrationScreen(
            onNavigate: _navigateTo,
            drawer: _buildDrawer(),
          ),
          FavoritesScreen(
            model: favoritesModel,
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
                icon: Icon(Icons.home),
                label: 'Home',
              ),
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
                  label: Text('${favoritesModel.count}'),
                  isLabelVisible: favoritesModel.count > 0,
                  child: const Icon(Icons.favorite),
                ),
                label: 'Favorites',
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: widget.onToggleTheme,
            child: Icon(
              widget.isDarkMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
          ),
        );
      },
    );
  }

  AppDrawer _buildDrawer() {
    return AppDrawer(
      currentIndex: selectedIndex,
      onNavigate: _navigateTo,
      favoriteCount: favoritesModel.count,
    );
  }
}

class _HomePage extends StatelessWidget {
  final AppDrawer drawer;
  final Function(int) onNavigate;

  const _HomePage({
    required this.drawer,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Café Ghyouf'),
      ),
      drawer: drawer,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.local_cafe,
                size: 90,
                color: colors.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Café Ghyouf',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              const Text(
                'Coffee • Food • Desserts',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onNavigate(1),
                  icon: const Icon(Icons.person),
                  label: const Text('Profile'),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onNavigate(2),
                  icon: const Icon(Icons.shopping_bag),
                  label: const Text('Explore Catalog'),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onNavigate(3),
                  icon: const Icon(Icons.app_registration),
                  label: const Text('Registration'),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => onNavigate(4),
                  icon: const Icon(Icons.favorite),
                  label: const Text('My Favorites'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}