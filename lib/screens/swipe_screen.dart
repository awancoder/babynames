import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';
import '../widgets/decorative_blobs.dart';
import '../widgets/empty_state.dart';
import '../database/baby_names_repository.dart';
import 'detail_screen.dart';

class SwipeScreen extends StatefulWidget {
  final FavoritesProvider favoritesProvider;
  final ThemeProvider themeProvider;
  final LanguageProvider languageProvider;

  const SwipeScreen({
    super.key,
    required this.favoritesProvider,
    required this.themeProvider,
    required this.languageProvider,
  });

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen>
    with TickerProviderStateMixin {
  late BabyNamesRepository _repository;
  late AnimationController _cardAnimationController;
  late AnimationController _skipButtonController;
  late AnimationController _loveButtonController;

  // Drag position lives in a ValueNotifier instead of setState fields so
  // dragging only repaints the small widgets listening to it (the active
  // card's transform + the stamp/button highlights) instead of rebuilding
  // the whole screen (app bar, peek cards, everything) on every pixel of
  // finger movement — that full rebuild was the source of the drag jank.
  final ValueNotifier<Offset> _dragOffset = ValueNotifier(Offset.zero);

  List<BabyName> _allBabyNames = [];
  int _currentIndex = 0;
  bool _isLoading = true;

  // Swipe terakhir + toast di atas layar (dengan tombol Undo) yang hilang
  // otomatis. Di atas, bukan SnackBar, supaya tombol Skip/Love tidak tertutup.
  BabyName? _lastSwipedName;
  bool _lastSwipeWasLove = false;
  bool _toastVisible = false;
  Timer? _toastTimer;

  @override
  void initState() {
    super.initState();
    _repository = BabyNamesRepository();
    _cardAnimationController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _skipButtonController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _loveButtonController = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _loadBabyNames();
  }

  Future<void> _loadBabyNames() async {
    try {
      await _repository.initialize();
      final names = await _repository.getAllBabyNames();
      setState(() {
        // Salinan, supaya cache repository (urut abjad, dipakai Home) tidak ikut teracak.
        _allBabyNames = List.of(names)..shuffle();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // Silent error - jangan tampilkan ke user
    }
  }

  /// Acak ulang urutan nama dan mulai dari awal.
  void _reshuffle() {
    HapticFeedback.selectionClick();
    _toastTimer?.cancel();
    setState(() {
      _allBabyNames = List.of(_allBabyNames)..shuffle();
      _currentIndex = 0;
      _lastSwipedName = null;
      _toastVisible = false;
    });
    _dragOffset.value = Offset.zero;
    _cardAnimationController.reset();
  }

  void _triggerSwipeFeedback(bool isLove) {
    HapticFeedback.mediumImpact();
    final controller = isLove ? _loveButtonController : _skipButtonController;
    controller.forward().then((_) => controller.reset());
  }

  void _onSwipe(bool isLove) async {
    if (_currentIndex >= _allBabyNames.length) return;

    final currentName = _allBabyNames[_currentIndex];

    _triggerSwipeFeedback(isLove);

    if (isLove) {
      widget.favoritesProvider.addFavorite(currentName.id);
    }

    await _cardAnimationController.forward().then((_) {
      if (mounted) {
        setState(() {
          _currentIndex++;
          _lastSwipedName = currentName;
          _lastSwipeWasLove = isLove;
          _toastVisible = true;
        });
        _toastTimer?.cancel();
        _toastTimer = Timer(const Duration(milliseconds: 2000), () {
          if (mounted) setState(() => _toastVisible = false);
        });
        _dragOffset.value = Offset.zero;
        _cardAnimationController.reset();
      }
    });
  }

  void _undoSwipe() {
    final name = _lastSwipedName;
    if (name == null || !_toastVisible || _currentIndex == 0) return;
    HapticFeedback.selectionClick();
    _toastTimer?.cancel();
    if (_lastSwipeWasLove) {
      widget.favoritesProvider.removeFavorite(name.id);
    }
    setState(() {
      _currentIndex--;
      _lastSwipedName = null;
      _toastVisible = false;
    });
    _dragOffset.value = Offset.zero;
    _cardAnimationController.reset();
  }

  void _onCardDragUpdate(DragUpdateDetails details) {
    _dragOffset.value += details.delta;
  }

  void _onCardDragEnd(DragEndDetails details) {
    const double swipeThreshold = 100;
    final dragX = _dragOffset.value.dx;

    if (dragX > swipeThreshold) {
      _onSwipe(true);
    } else if (dragX < -swipeThreshold) {
      _onSwipe(false);
    } else {
      _dragOffset.value = Offset.zero;
    }
  }

  double _getSkipOpacity(double dragX) {
    if (dragX < -30) {
      return ((dragX.abs() - 30) / 100.0).clamp(0.0, 1.0);
    }
    return 0.0;
  }

  double _getLoveOpacity(double dragX) {
    if (dragX > 30) {
      return ((dragX - 30) / 100.0).clamp(0.0, 1.0);
    }
    return 0.0;
  }

  @override
  void dispose() {
    _toastTimer?.cancel();
    _cardAnimationController.dispose();
    _skipButtonController.dispose();
    _loveButtonController.dispose();
    _dragOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = widget.languageProvider.language;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(Strings.getSwipeTitle(currentLanguage))),
        body: Center(
          child: CircularProgressIndicator(color: colorScheme.primary),
        ),
      );
    }

    if (_currentIndex >= _allBabyNames.length) {
      return Scaffold(
        appBar: AppBar(title: Text(Strings.getSwipeTitle(currentLanguage))),
        body: Center(
          child: EmptyState(
            emoji: '🎉',
            title: Strings.getSwipeAllDoneTitle(currentLanguage),
            subtitle: Strings.getSwipeAllDoneSubtitle(currentLanguage),
          ),
        ),
      );
    }

    final currentName = _allBabyNames[_currentIndex];
    final peek1 = _currentIndex + 1 < _allBabyNames.length
        ? _allBabyNames[_currentIndex + 1]
        : null;
    final peek2 = _currentIndex + 2 < _allBabyNames.length
        ? _allBabyNames[_currentIndex + 2]
        : null;
    final progress = (_currentIndex + 1) / _allBabyNames.length;

    // Built once per name change — NOT rebuilt on every drag frame. Only the
    // ValueListenableBuilders below (transform + stamps + button highlight)
    // re-render while dragging.
    final activeCard = _buildCard(
      context: context,
      colorScheme: colorScheme,
      currentLanguage: currentLanguage,
      currentName: currentName,
      dragListenable: _dragOffset,
    );
    final peek1Card = peek1 == null
        ? null
        : _buildCard(
            context: context,
            colorScheme: colorScheme,
            currentLanguage: currentLanguage,
            currentName: peek1,
            dragListenable: null,
          );
    final peek2Card = peek2 == null
        ? null
        : _buildCard(
            context: context,
            colorScheme: colorScheme,
            currentLanguage: currentLanguage,
            currentName: peek2,
            dragListenable: null,
          );

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.getSwipeTitle(currentLanguage)),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle_rounded),
            color: colorScheme.onPrimary,
            tooltip: currentLanguage == AppLanguage.id
                ? 'Acak ulang'
                : 'Shuffle again',
            onPressed: _reshuffle,
          ),
          Center(
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: colorScheme.onPrimary.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '${_currentIndex + 1} / ${_allBabyNames.length}',
                style: Material3TextStyles.labelMedium(
                  colorScheme,
                ).copyWith(color: colorScheme.onPrimary),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: ClipRRect(
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: colorScheme.onPrimary.withValues(alpha: 0.18),
              valueColor: AlwaysStoppedAnimation(colorScheme.onPrimary),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // Vivid themed backdrop — full-bleed, deliberately outside the
          // SafeArea below so it still extends behind the status bar.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  colorScheme.primary,
                  colorScheme.tertiary.withValues(alpha: 0.85),
                  colorScheme.surface,
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          DecorativeBlobs(
            primary: colorScheme.onPrimary,
            secondary: colorScheme.onPrimary,
          ),

          // Interactive content sits inside its own SafeArea so it never
          // crowds the status bar or the system gesture/nav area — the
          // decorative layers above stay full-bleed regardless.
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (peek2Card != null)
                        Transform.scale(
                          scale: 0.88,
                          child: Transform.translate(
                            offset: const Offset(0, 28),
                            child: Opacity(opacity: 0.3, child: peek2Card),
                          ),
                        ),
                      if (peek1Card != null)
                        Transform.scale(
                          scale: 0.94,
                          child: Transform.translate(
                            offset: const Offset(0, 14),
                            child: Opacity(opacity: 0.55, child: peek1Card),
                          ),
                        ),
                      GestureDetector(
                        onHorizontalDragUpdate: _onCardDragUpdate,
                        onHorizontalDragEnd: _onCardDragEnd,
                        child: ValueListenableBuilder<Offset>(
                          valueListenable: _dragOffset,
                          builder: (context, offset, child) {
                            return Transform.translate(
                              offset: Offset(offset.dx, offset.dy * 0.5),
                              child: Transform.rotate(
                                angle: offset.dx / 900,
                                child: Opacity(
                                  opacity:
                                      1 - (offset.dx.abs() / 500).clamp(0, 1),
                                  child: child,
                                ),
                              ),
                            );
                          },
                          child: activeCard,
                        ),
                      ),
                    ],
                  ),
                ),

                // Action buttons
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: ValueListenableBuilder<Offset>(
                    valueListenable: _dragOffset,
                    builder: (context, offset, _) {
                      final dragProgress = (offset.dx.abs() / 250).clamp(
                        0.0,
                        1.0,
                      );
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildActionButton(
                            icon: Icons.close_rounded,
                            tooltip: Strings.getSwipeSkipLabel(currentLanguage),
                            color: colorScheme.onSurfaceVariant,
                            colorScheme: colorScheme,
                            controller: _skipButtonController,
                            highlight:
                                dragProgress * _getSkipOpacity(offset.dx),
                            onTap: () => _onSwipe(false),
                          ),
                          const SizedBox(width: 28),
                          _buildActionButton(
                            icon: Icons.favorite_rounded,
                            tooltip: Strings.getSwipeLoveLabel(currentLanguage),
                            color: colorScheme.error,
                            colorScheme: colorScheme,
                            controller: _loveButtonController,
                            highlight:
                                dragProgress * _getLoveOpacity(offset.dx),
                            onTap: () => _onSwipe(true),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Toast di atas dengan tombol Undo
          Positioned(
            top: 8,
            left: 16,
            right: 16,
            child: SafeArea(child: _buildToast(colorScheme, currentLanguage)),
          ),
        ],
      ),
    );
  }

  Widget _buildToast(ColorScheme colorScheme, AppLanguage language) {
    final name = _lastSwipedName;
    final isLove = _lastSwipeWasLove;
    return IgnorePointer(
      ignoring: !_toastVisible,
      child: AnimatedSlide(
        offset: _toastVisible ? Offset.zero : const Offset(0, -0.6),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: _toastVisible ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: name == null
              ? const SizedBox.shrink()
              : Material(
                  color: colorScheme.inverseSurface,
                  elevation: 6,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
                    child: Row(
                      children: [
                        Icon(
                          isLove ? Icons.favorite_rounded : Icons.close_rounded,
                          size: 18,
                          color: isLove
                              ? colorScheme.error
                              : colorScheme.onInverseSurface,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            '${isLove ? Strings.getSwipeLoveLabel(language) : Strings.getSwipeSkipLabel(language)} · ${name.name}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: colorScheme.onInverseSurface,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _undoSwipe,
                          child: Text(
                            Strings.getUndoLabel(language),
                            style: TextStyle(
                              color: colorScheme.inversePrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required ColorScheme colorScheme,
    required AppLanguage currentLanguage,
    required BabyName currentName,
    required ValueListenable<Offset>? dragListenable,
  }) {
    final isBoy = currentName.gender == 'boy';
    final accent = isBoy ? colorScheme.primary : colorScheme.tertiary;
    // Both gradient stops stay fully saturated (never a pale *Container tone)
    // so white header text keeps enough contrast top-to-bottom.
    final accentEnd = isBoy ? colorScheme.tertiary : colorScheme.primary;
    final interactive = dragListenable != null;

    return Card(
      elevation: interactive ? 6 : 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.88,
        constraints: const BoxConstraints(maxWidth: 400, maxHeight: 520),
        color: colorScheme.surface,
        child: SingleChildScrollView(
          physics: interactive
              ? const ClampingScrollPhysics()
              : const NeverScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Colorful header cap
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      accent,
                      Color.lerp(accent, accentEnd, 0.55)!,
                      accentEnd,
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    // Drag stamps — the only part of the (otherwise cached)
                    // card that still reacts live to drag position.
                    SizedBox(
                      height: 32,
                      child: dragListenable == null
                          ? null
                          : ValueListenableBuilder<Offset>(
                              valueListenable: dragListenable,
                              builder: (context, offset, _) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Opacity(
                                      opacity: _getSkipOpacity(offset.dx),
                                      child: _buildStamp(
                                        label: Strings.getSwipeSkipLabel(
                                          currentLanguage,
                                        ),
                                        icon: Icons.close_rounded,
                                      ),
                                    ),
                                    Opacity(
                                      opacity: _getLoveOpacity(offset.dx),
                                      child: _buildStamp(
                                        label: Strings.getSwipeLoveLabel(
                                          currentLanguage,
                                        ),
                                        icon: Icons.favorite_rounded,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                      child: Center(
                        child: Container(
                          width: 88,
                          height: 88,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colorScheme.surface,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.15),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              isBoy ? '♂' : '♀',
                              style:
                                  Material3TextStyles.headlineLarge(
                                    colorScheme,
                                  ).copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      currentName.name,
                      textAlign: TextAlign.center,
                      style: Material3TextStyles.headlineMedium(colorScheme)
                          .copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.public_rounded,
                          size: 14,
                          color: colorScheme.onPrimary.withValues(alpha: 0.9),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            currentLanguage == AppLanguage.id
                                ? currentName.origin
                                : currentName.origin_en,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Material3TextStyles.bodyMedium(colorScheme)
                                .copyWith(
                                  color: colorScheme.onPrimary.withValues(
                                    alpha: 0.9,
                                  ),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Meaning + action
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: [
                          Icon(
                            Icons.menu_book_rounded,
                            size: 16,
                            color: accent,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            Strings.getMeaningText(currentLanguage),
                            style: Material3TextStyles.labelLarge(
                              colorScheme,
                            ).copyWith(color: accent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        currentLanguage == AppLanguage.id
                            ? currentName.meaning
                            : currentName.meaning_en,
                        style: Material3TextStyles.bodyMedium(
                          colorScheme,
                        ).copyWith(color: colorScheme.onSurface, height: 1.5),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: !interactive
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailScreen(
                                      babyName: currentName,
                                      favoritesProvider:
                                          widget.favoritesProvider,
                                      languageProvider: widget.languageProvider,
                                    ),
                                  ),
                                );
                              },
                        icon: const Icon(Icons.info_outline_rounded, size: 18),
                        label: Text(
                          Strings.getViewDetailButton(currentLanguage),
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

  Widget _buildStamp({required String label, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.black87),
          const SizedBox(width: 4),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  static const double _actionSize = 68;

  /// Tombol bulat putih dengan ikon berwarna. Saat kartu digeser ke arahnya
  /// ([highlight] 0..1) tombol terisi warna dan ikon jadi putih, sehingga
  /// jelas apa yang akan terjadi jika kartu dilepas.
  Widget _buildActionButton({
    required IconData icon,
    required String tooltip,
    required Color color,
    required ColorScheme colorScheme,
    required AnimationController controller,
    required double highlight,
    required VoidCallback onTap,
  }) {
    final scale = (1.0 + highlight * 0.12).clamp(1.0, 1.15);
    return Tooltip(
      message: tooltip,
      child: ScaleTransition(
        scale: Tween<double>(
          begin: 1.0,
          end: 0.88,
        ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut)),
        child: Transform.scale(
          scale: scale,
          child: Container(
            width: _actionSize,
            height: _actionSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(colorScheme.surface, color, highlight),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.14),
                  blurRadius: 14,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onTap,
                customBorder: const CircleBorder(),
                child: Icon(
                  icon,
                  size: _actionSize * 0.46,
                  color: Color.lerp(color, Colors.white, highlight),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
