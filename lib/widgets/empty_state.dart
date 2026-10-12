import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';

/// Shared "nothing here yet" / celebratory placeholder: a soft gradient
/// badge with an emoji, a title, and a subtitle. Used by Favorites (no
/// favorites yet), Swipe (all done), and Home (no search results).
class EmptyState extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Widget? extra;

  const EmptyState({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Scrollable + minHeight: tetap di tengah saat ruang cukup, tapi tidak
    // overflow saat ruang sempit (mis. keyboard terbuka di Home).
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight.isFinite
                ? (constraints.maxHeight - 32).clamp(0.0, double.infinity)
                : 0,
          ),
          child: Center(child: _buildContent(colorScheme)),
        ),
      ),
    );
  }

  Widget _buildContent(ColorScheme colorScheme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colorScheme.primaryContainer,
                colorScheme.tertiaryContainer,
              ],
            ),
          ),
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 56)),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Material3TextStyles.titleLarge(
            colorScheme,
          ).copyWith(color: colorScheme.primary),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: Material3TextStyles.bodyMedium(
            colorScheme,
          ).copyWith(color: colorScheme.onSurfaceVariant, height: 1.5),
        ),
        if (extra != null) ...[const SizedBox(height: 20), extra!],
      ],
    );
  }
}
