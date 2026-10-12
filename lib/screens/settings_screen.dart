import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/app_theme.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';
import 'about_screen.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getSettingsTitle(currentLanguage)),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildSettingSection(
                context: context,
                icon: '🌐',
                title: Strings.getLanguageLabel(currentLanguage),
                children: [
                  _buildOptionTile(
                    context: context,
                    isSelected: currentLanguage == AppLanguage.id,
                    leading: Strings.getIndonesian(currentLanguage),
                    onTap: () {
                      widget.languageProvider.setLanguage(AppLanguage.id);
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildOptionTile(
                    context: context,
                    isSelected: currentLanguage == AppLanguage.en,
                    leading: Strings.getEnglish(currentLanguage),
                    onTap: () {
                      widget.languageProvider.setLanguage(AppLanguage.en);
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _buildSettingSection(
                context: context,
                icon: '🎨',
                title: Strings.getThemeLabel(currentLanguage),
                children: [
                  _buildOptionTile(
                    context: context,
                    isSelected:
                        widget.themeProvider.themeType == AppThemeType.blue,
                    leadingEmoji: '💙',
                    leading: Strings.getBlueTheme(currentLanguage),
                    onTap: () {
                      widget.themeProvider.setTheme(AppThemeType.blue);
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildOptionTile(
                    context: context,
                    isSelected:
                        widget.themeProvider.themeType == AppThemeType.pink,
                    leadingEmoji: '💗',
                    leading: Strings.getPinkTheme(currentLanguage),
                    onTap: () {
                      widget.themeProvider.setTheme(AppThemeType.pink);
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 10),
                  _buildOptionTile(
                    context: context,
                    isSelected:
                        widget.themeProvider.themeType == AppThemeType.yellow,
                    leadingEmoji: '💛',
                    leading: Strings.getYellowTheme(currentLanguage),
                    onTap: () {
                      widget.themeProvider.setTheme(AppThemeType.yellow);
                      setState(() {});
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _buildNavigationTile(
                context: context,
                icon: 'ℹ️',
                title: Strings.getAboutApp(currentLanguage),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AboutScreen(
                        languageProvider: widget.languageProvider,
                      ),
                    ),
                  );
                },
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
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outlineVariant, width: 1),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primaryContainer,
                      colorScheme.primary.withValues(alpha: 0.4),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(icon, style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildOptionTile({
    required BuildContext context,
    required bool isSelected,
    required String leading,
    required VoidCallback onTap,
    String? leadingEmoji,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: isSelected
          ? colorScheme.primaryContainer
          : colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isSelected ? colorScheme.primary : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (leadingEmoji != null) ...[
                    Text(leadingEmoji, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 10),
                  ],
                  Text(
                    leading,
                    style: Material3TextStyles.bodyMedium(colorScheme).copyWith(
                      fontWeight: isSelected
                          ? FontWeight.w800
                          : FontWeight.w600,
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? colorScheme.primary : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.outline,
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Icon(
                        Icons.check_rounded,
                        color: colorScheme.onPrimary,
                        size: 16,
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationTile({
    required BuildContext context,
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: colorScheme.surfaceContainer,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: colorScheme.outlineVariant, width: 1),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primaryContainer,
                      colorScheme.primary.withValues(alpha: 0.4),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(icon, style: const TextStyle(fontSize: 20)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
