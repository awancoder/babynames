import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';
import '../widgets/name_card.dart';
import '../database/baby_names_repository.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final FavoritesProvider favoritesProvider;
  final ThemeProvider themeProvider;
  final LanguageProvider languageProvider;

  const FavoritesScreen({
    super.key,
    required this.favoritesProvider,
    required this.themeProvider,
    required this.languageProvider,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late BabyNamesRepository _repository;
  List<BabyName> _allBabyNames = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _repository = BabyNamesRepository();
    _loadBabyNames();
  }

  Future<void> _loadBabyNames() async {
    try {
      await _repository.initialize();
      final names = await _repository.getAllBabyNames();
      setState(() {
        _allBabyNames = names;
        _isLoading = false;
      });
    } catch (e) {
      print('DEBUG: Error loading names: $e');
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error loading names: $e')),
        );
      }
    }
  }

  List<BabyName> _getFavoriteNames() {
    return _allBabyNames
        .where((name) => widget.favoritesProvider.isFavorite(name.id))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = widget.languageProvider.language;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(Strings.getFavoritesTitle(currentLanguage)),
          elevation: 0,
        ),
        body: Center(
          child: CircularProgressIndicator(
            color: colorScheme.primary,
          ),
        ),
      );
    }

    final favoriteNames = _getFavoriteNames();

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getFavoritesTitle(currentLanguage)),
        elevation: 0,
      ),
      body: favoriteNames.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.primaryContainer,
                    ),
                    child: Center(
                      child: Text(
                        '💝',
                        style: TextStyle(fontSize: 48),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    Strings.getNoFavorites(currentLanguage),
                    style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Strings.getAddFavoriteHint(currentLanguage),
                    textAlign: TextAlign.center,
                    style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      Strings.getClickHeartHint(currentLanguage),
                      style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: favoriteNames.length,
              itemBuilder: (context, index) {
                final name = favoriteNames[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  child: NameCard(
                    babyName: name,
                    isFavorite: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(
                            babyName: name,
                            favoritesProvider: widget.favoritesProvider,
                            languageProvider: widget.languageProvider,
                          ),
                        ),
                      );
                    },
                    onFavoriteTap: () {
                      _showRemoveFavoriteConfirmation(context, name);
                    },
                    languageProvider: widget.languageProvider,
                  ),
                );
              },
            ),
    );
  }

  void _showRemoveFavoriteConfirmation(BuildContext context, BabyName name) {
    final currentLanguage = widget.languageProvider.language;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          currentLanguage == AppLanguage.id
              ? 'Hapus dari Favorit?'
              : 'Remove from Favorites?',
        ),
        content: Text(
          currentLanguage == AppLanguage.id
              ? 'Apakah Anda yakin ingin menghapus ${name.name} dari favorit?'
              : 'Are you sure you want to remove ${name.name} from favorites?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              currentLanguage == AppLanguage.id ? 'Batal' : 'Cancel',
            ),
          ),
          FilledButton(
            onPressed: () {
              widget.favoritesProvider.toggleFavorite(name.id);
              setState(() {});
              Navigator.pop(context);
            },
            child: Text(
              currentLanguage == AppLanguage.id ? 'Hapus' : 'Delete',
            ),
          ),
        ],
      ),
    );
  }
}
