import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/material3_text_styles.dart';
import '../providers/language_provider.dart';
import '../utils/strings.dart';

class AboutScreen extends StatelessWidget {
  final LanguageProvider languageProvider;

  const AboutScreen({super.key, required this.languageProvider});

  static final Uri _companyUrl = Uri.parse('https://company.awandigitals.com');

  Future<void> _openCompanyWebsite(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final launched = await launchUrl(
      _companyUrl,
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      messenger.showSnackBar(
        SnackBar(content: Text('Could not open $_companyUrl')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = languageProvider.language;

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getAboutApp(currentLanguage)),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [colorScheme.primary, colorScheme.tertiary],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('👶', style: TextStyle(fontSize: 44)),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                Strings.getAppTitle(currentLanguage),
                style: Material3TextStyles.titleLarge(
                  colorScheme,
                ).copyWith(color: colorScheme.primary),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  Strings.getAppVersion(currentLanguage),
                  style: Material3TextStyles.labelMedium(
                    colorScheme,
                  ).copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: colorScheme.outlineVariant,
                    width: 1,
                  ),
                ),
                child: Text(
                  Strings.getAppDescription(currentLanguage),
                  textAlign: TextAlign.center,
                  style: Material3TextStyles.bodyMedium(
                    colorScheme,
                  ).copyWith(color: colorScheme.onSurfaceVariant, height: 1.6),
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () => _openCompanyWebsite(context),
                icon: const Icon(Icons.language_rounded, size: 18),
                label: const Text('Company'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
