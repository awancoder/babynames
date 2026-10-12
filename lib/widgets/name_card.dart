import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/language_provider.dart';

class NameCard extends StatelessWidget {
  final BabyName babyName;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteTap;
  final LanguageProvider languageProvider;

  const NameCard({
    super.key,
    required this.babyName,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteTap,
    required this.languageProvider,
  });

  String _getMeaningByLanguage(AppLanguage language) {
    return language == AppLanguage.id ? babyName.meaning : babyName.meaning_en;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = languageProvider.language;
    final isBoy = babyName.gender == 'boy';

    return Material(
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: colorScheme.outlineVariant, width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Gender avatar
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: isBoy
                          ? [
                              colorScheme.primaryContainer,
                              colorScheme.primary.withValues(alpha: 0.55),
                            ]
                          : [
                              colorScheme.tertiaryContainer,
                              colorScheme.tertiary.withValues(alpha: 0.55),
                            ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      isBoy ? '♂' : '♀',
                      style: Material3TextStyles.headlineSmall(colorScheme)
                          .copyWith(
                            color: isBoy
                                ? colorScheme.onPrimaryContainer
                                : colorScheme.onTertiaryContainer,
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Name and details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        babyName.name,
                        style: Material3TextStyles.titleMedium(
                          colorScheme,
                        ).copyWith(color: colorScheme.primary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getMeaningByLanguage(currentLanguage),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Material3TextStyles.bodySmall(
                          colorScheme,
                        ).copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.public_rounded,
                            size: 12,
                            color: colorScheme.onSurfaceVariant.withValues(
                              alpha: 0.7,
                            ),
                          ),
                          const SizedBox(width: 3),
                          Flexible(
                            child: Text(
                              babyName.origin,
                              overflow: TextOverflow.ellipsis,
                              style: Material3TextStyles.labelSmall(colorScheme)
                                  .copyWith(
                                    color: colorScheme.onSurfaceVariant
                                        .withValues(alpha: 0.7),
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),

                // Favorite button
                GestureDetector(
                  onTap: onFavoriteTap,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFavorite
                          ? colorScheme.error
                          : colorScheme.surfaceContainerHighest,
                      boxShadow: isFavorite
                          ? [
                              BoxShadow(
                                color: colorScheme.error.withValues(
                                  alpha: 0.35,
                                ),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavorite
                          ? colorScheme.onError
                          : colorScheme.onSurfaceVariant,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
