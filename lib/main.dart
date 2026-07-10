import 'package:flutter/material.dart';
import 'config/material3_colors.dart';
import 'models/app_theme.dart';
import 'providers/favorites_provider.dart';
import 'providers/language_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/home_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/swipe_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nama Bayi Ku',
      theme: Material3ThemeBuilder.buildBlueTheme(),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  late final FavoritesProvider _favoritesProvider;
  late final ThemeProvider _themeProvider;
  late final LanguageProvider _languageProvider;

  @override
  void initState() {
    super.initState();
    _favoritesProvider = FavoritesProvider();
    _themeProvider = ThemeProvider();
    _languageProvider = LanguageProvider();
  }

  @override
  void dispose() {
    _favoritesProvider.dispose();
    _themeProvider.dispose();
    _languageProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        _themeProvider,
        _languageProvider,
      ]),
      builder: (context, child) {
        final currentTheme = _themeProvider.themeType == AppThemeType.blue
            ? Material3ThemeBuilder.buildBlueTheme()
            : Material3ThemeBuilder.buildPinkTheme();
        final currentLanguage = _languageProvider.language;

        return MaterialApp(
          title: 'Nama Bayi Ku',
          theme: currentTheme,
          home: Scaffold(
            body: IndexedStack(
              index: _selectedIndex,
              children: [
                HomeScreen(
                  favoritesProvider: _favoritesProvider,
                  themeProvider: _themeProvider,
                  languageProvider: _languageProvider,
                ),
                SwipeScreen(
                  favoritesProvider: _favoritesProvider,
                  themeProvider: _themeProvider,
                  languageProvider: _languageProvider,
                ),
                FavoritesScreen(
                  favoritesProvider: _favoritesProvider,
                  themeProvider: _themeProvider,
                  languageProvider: _languageProvider,
                ),
                SettingsScreen(
                  themeProvider: _themeProvider,
                  languageProvider: _languageProvider,
                ),
              ],
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              destinations: [
                NavigationDestination(
                  selectedIcon: const Icon(Icons.home),
                  icon: const Icon(Icons.home_outlined),
                  label: _getNavLabel('home', currentLanguage),
                ),
                NavigationDestination(
                  selectedIcon: const Icon(Icons.favorite),
                  icon: const Icon(Icons.favorite),
                  label: _getNavLabel('swipe', currentLanguage),
                ),
                NavigationDestination(
                  selectedIcon: const Icon(Icons.favorite),
                  icon: const Icon(Icons.favorite_border),
                  label: _getNavLabel('favorite', currentLanguage),
                ),
                NavigationDestination(
                  selectedIcon: const Icon(Icons.settings),
                  icon: const Icon(Icons.settings_outlined),
                  label: _getNavLabel('settings', currentLanguage),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getNavLabel(String key, AppLanguage language) {
    if (key == 'home') {
      return language == AppLanguage.id ? 'Beranda' : 'Home';
    } else if (key == 'swipe') {
      return language == AppLanguage.id ? 'Swipe' : 'Swipe';
    } else if (key == 'favorite') {
      return language == AppLanguage.id ? 'Favorit' : 'Favorite';
    } else {
      return language == AppLanguage.id ? 'Setelan' : 'Settings';
    }
  }
}
