import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/language_provider.dart';
import '../utils/strings.dart';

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
    return language == AppLanguage.id
        ? babyName.meaning
        : babyName.meaning_en;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = languageProvider.language;

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: colorScheme.surface,
            border: Border.all(
              color: colorScheme.outlineVariant,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Gender Icon Circle
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: babyName.gender == 'boy'
                        ? colorScheme.primaryContainer
                        : colorScheme.secondaryContainer,
                  ),
                  child: Center(
                    child: Text(
                      babyName.gender == 'boy' ? '♂' : '♀',
                      style: Material3TextStyles.headlineSmall(colorScheme).copyWith(
                        fontSize: 24,
                        color: babyName.gender == 'boy'
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Name and Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        babyName.name,
                        style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                          color: colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _getMeaningByLanguage(currentLanguage),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                          color: colorScheme.onSurfaceVariant,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${Strings.getOriginLabel(languageProvider.language)}${babyName.origin}',
                        style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),

                // Heart Button
                GestureDetector(
                  onTap: onFavoriteTap,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFavorite
                          ? colorScheme.errorContainer
                          : colorScheme.surfaceContainerHighest,
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite
                          ? colorScheme.error
                          : colorScheme.onSurfaceVariant,
                      size: 20,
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
