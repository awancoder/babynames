import 'package:flutter/material.dart';

/// Soft, oversized translucent circles used as a playful backdrop accent.
/// Always built from theme colors (never fixed hex) so it follows whichever
/// theme is active. Drop it as the first child of a [Stack]; it fills and
/// clips itself to the parent's bounds.
class DecorativeBlobs extends StatelessWidget {
  final Color primary;
  final Color secondary;

  const DecorativeBlobs({
    super.key,
    required this.primary,
    required this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ClipRect(
        child: Stack(
          children: [
            Positioned(
              top: -60,
              right: -50,
              child: _blob(190, primary.withValues(alpha: 0.20)),
            ),
            Positioned(
              top: 60,
              left: -70,
              child: _blob(140, secondary.withValues(alpha: 0.18)),
            ),
            Positioned(
              bottom: -80,
              right: -30,
              child: _blob(210, secondary.withValues(alpha: 0.14)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
