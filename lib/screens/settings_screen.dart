import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/app_theme.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';

class SettingsScreen extends StatefulWidget {
  final ThemeProvider themeProvider;
  final LanguageProvider languageProvider;

  const SettingsScreen({
    super.key,
    required this.themeProvider,
    required this.languageProvider,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final currentLanguage = widget.languageProvider.language;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getSettingsTitle(currentLanguage)),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Language Section
              _buildSettingSection(
                context: context,
                icon: '🌐',
                title: Strings.getLanguageLabel(currentLanguage),
                children: [
                  _buildLanguageOption(
                    context: context,
                    language: AppLanguage.id,
                    label: Strings.getIndonesian(currentLanguage),
                  ),
                  const SizedBox(height: 8),
                  _buildLanguageOption(
                    context: context,
                    language: AppLanguage.en,
                    label: Strings.getEnglish(currentLanguage),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Theme Section
              _buildSettingSection(
                context: context,
                icon: '🎨',
                title: Strings.getThemeLabel(currentLanguage),
                children: [
                  _buildThemeOption(
                    context: context,
                    themeType: AppThemeType.blue,
                    label: Strings.getBlueTheme(currentLanguage),
                    emoji: '💙',
                  ),
                  const SizedBox(height: 8),
                  _buildThemeOption(
                    context: context,
                    themeType: AppThemeType.pink,
                    label: Strings.getPinkTheme(currentLanguage),
                    emoji: '💗',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // About Section
              _buildSettingSection(
                context: context,
                icon: 'ℹ️',
                title: Strings.getAboutApp(currentLanguage),
                children: [
                  Text(
                    Strings.getAppVersion(currentLanguage),
                    style: Material3TextStyles.labelMedium(colorScheme).copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    Strings.getAppDescription(currentLanguage),
                    style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingSection({
    required BuildContext context,
    required String icon,
    required String title,
    required List<Widget> children,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Text(
                title,
                style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildLanguageOption({
    required BuildContext context,
    required AppLanguage language,
    required String label,
  }) {
    final isSelected = widget.languageProvider.language == language;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        widget.languageProvider.setLanguage(language);
        setState(() {});
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                color: isSelected
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.onSurface,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required AppThemeType themeType,
    required String label,
    required String emoji,
  }) {
    final isSelected = widget.themeProvider.themeType == themeType;
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        widget.themeProvider.setTheme(themeType);
        setState(() {});
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 18)),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: isSelected
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: colorScheme.primary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
