import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../utils/strings.dart';
import '../widgets/decorative_blobs.dart';

class DetailScreen extends StatefulWidget {
  final BabyName babyName;
  final FavoritesProvider favoritesProvider;
  final LanguageProvider languageProvider;

  const DetailScreen({
    super.key,
    required this.babyName,
    required this.favoritesProvider,
    required this.languageProvider,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final isFavorite = widget.favoritesProvider.isFavorite(widget.babyName.id);
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = widget.languageProvider.language;

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getDetailTitle(currentLanguage)),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section with gradient
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [colorScheme.primary, colorScheme.tertiary],
                    ),
                  ),
                  child: Stack(
                    children: [
                      DecorativeBlobs(
                        primary: colorScheme.onPrimary,
                        secondary: colorScheme.onPrimary,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 36,
                          horizontal: 24,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            children: [
                              // Gender avatar
                              Container(
                                width: 84,
                                height: 84,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: colorScheme.surface,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.15,
                                      ),
                                      blurRadius: 12,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    widget.babyName.gender == 'boy' ? '♂' : '♀',
                                    style:
                                        Material3TextStyles.headlineLarge(
                                          colorScheme,
                                        ).copyWith(
                                          color: colorScheme.primary,
                                          fontWeight: FontWeight.w900,
                                        ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Name
                              Hero(
                                tag: widget.babyName.id,
                                child: Text(
                                  widget.babyName.name,
                                  textAlign: TextAlign.center,
                                  style:
                                      Material3TextStyles.displayLarge(
                                        colorScheme,
                                      ).copyWith(
                                        color: colorScheme.onPrimary,
                                        fontSize: 42,
                                        fontWeight: FontWeight.w900,
                                      ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Gender Badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary.withValues(
                                    alpha: 0.2,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  widget.babyName.gender == 'boy'
                                      ? Strings.getFilterMale(currentLanguage)
                                      : Strings.getFilterFemale(
                                          currentLanguage,
                                        ),
                                  style: Material3TextStyles.labelMedium(
                                    colorScheme,
                                  ).copyWith(color: colorScheme.onPrimary),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Content Section
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Meaning Section
                    _buildDetailCard(
                      context: context,
                      icon: '📖',
                      title: Strings.getMeaningText(currentLanguage),
                      content: _getMeaningByLanguage(currentLanguage),
                      colorScheme: colorScheme,
                    ),
                    const SizedBox(height: 16),

                    // Origin Section
                    _buildDetailCard(
                      context: context,
                      icon: '🌍',
                      title: Strings.getOriginText(currentLanguage),
                      content: widget.babyName.origin,
                      colorScheme: colorScheme,
                    ),
                    const SizedBox(height: 24),

                    // Favorite Button
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (isFavorite) {
                            _showRemoveFavoriteConfirmation(context);
                          } else {
                            widget.favoritesProvider.toggleFavorite(
                              widget.babyName.id,
                            );
                            setState(() {});
                          }
                        },
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                        ),
                        label: Text(
                          isFavorite
                              ? Strings.getRemoveFromFavorite(currentLanguage)
                              : Strings.getAddToFavorite(currentLanguage),
                          style: Material3TextStyles.labelLarge(colorScheme),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFavorite
                              ? colorScheme.error
                              : colorScheme.primary,
                          foregroundColor: isFavorite
                              ? colorScheme.onError
                              : colorScheme.onPrimary,
                          shape: const StadiumBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getMeaningByLanguage(AppLanguage language) {
    return language == AppLanguage.id
        ? widget.babyName.meaning
        : widget.babyName.meaning_en;
  }

  Widget _buildDetailCard({
    required BuildContext context,
    required String icon,
    required String title,
    required String content,
    required ColorScheme colorScheme,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Text(
              title,
              style: Material3TextStyles.labelLarge(
                colorScheme,
              ).copyWith(color: colorScheme.primary),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colorScheme.outlineVariant, width: 1),
          ),
          child: Text(
            content,
            style: Material3TextStyles.bodySmall(colorScheme).copyWith(
              color: colorScheme.onSurface,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  void _showRemoveFavoriteConfirmation(BuildContext context) {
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
              ? 'Apakah Anda yakin ingin menghapus ${widget.babyName.name} dari favorit?'
              : 'Are you sure you want to remove ${widget.babyName.name} from favorites?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(currentLanguage == AppLanguage.id ? 'Batal' : 'Cancel'),
          ),
          FilledButton(
            onPressed: () {
              widget.favoritesProvider.toggleFavorite(widget.babyName.id);
              setState(() {});
              Navigator.pop(context);
            },
            child: Text(currentLanguage == AppLanguage.id ? 'Hapus' : 'Delete'),
          ),
        ],
      ),
    );
  }
}
