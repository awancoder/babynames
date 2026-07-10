import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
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

class _SwipeScreenState extends State<SwipeScreen> with TickerProviderStateMixin {
  late BabyNamesRepository _repository;
  late AnimationController _cardAnimationController;
  late AnimationController _scaleAnimationController;
  late AnimationController _skipButtonController;
  late AnimationController _loveButtonController;

  List<BabyName> _allBabyNames = [];
  Set<String> _swipedIds = {};
  int _currentIndex = 0;
  bool _isLoading = true;
  double _dragX = 0;
  double _dragY = 0;

  @override
  void initState() {
    super.initState();
    _repository = BabyNamesRepository();
    _cardAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _scaleAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _skipButtonController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _loveButtonController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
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
      // Silent error - jangan tampilkan ke user
    }
  }

  void _playSwipeSound(bool isLove) {
    // Haptic feedback for tactile response
    HapticFeedback.mediumImpact();

    // Trigger button animation
    final controller = isLove ? _loveButtonController : _skipButtonController;
    controller.forward().then((_) {
      controller.reset();
    });
  }

  void _onSwipe(bool isLove) async {
    if (_currentIndex >= _allBabyNames.length) return;

    final currentName = _allBabyNames[_currentIndex];
    final currentLanguage = widget.languageProvider.language;

    // Play sound and animation
    _playSwipeSound(isLove);

    setState(() {
      _swipedIds.add(currentName.id);
    });

    if (isLove) {
      widget.favoritesProvider.addFavorite(currentName.id);
    }

    // Show toast notification
    final message = isLove
        ? '❤️ ${currentLanguage == AppLanguage.id ? 'Suka' : 'Love'}: ${currentName.name}'
        : '⊘ ${currentLanguage == AppLanguage.id ? 'Skip' : 'Skip'}: ${currentName.name}';

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          duration: const Duration(seconds: 3),
          backgroundColor: isLove ? Colors.red : Colors.grey[700],
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }

    await _cardAnimationController.forward().then((_) {
      if (mounted) {
        setState(() {
          _currentIndex++;
          _dragX = 0;
          _dragY = 0;
        });
        _cardAnimationController.reset();
      }
    });
  }

  void _onCardDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragX += details.delta.dx;
      _dragY += details.delta.dy;
    });
  }

  void _onCardDragEnd(DragEndDetails details) {
    const double swipeThreshold = 100;

    if (_dragX > swipeThreshold) {
      _onSwipe(true);
    } else if (_dragX < -swipeThreshold) {
      _onSwipe(false);
    } else {
      setState(() {
        _dragX = 0;
        _dragY = 0;
      });
    }
  }

  double _getSkipOpacity() {
    if (_dragX < -30) {
      return ((_dragX.abs() - 30) / 100.0).clamp(0.0, 1.0);
    }
    return 0.0;
  }

  double _getLoveOpacity() {
    if (_dragX > 30) {
      return ((_dragX - 30) / 100.0).clamp(0.0, 1.0);
    }
    return 0.0;
  }

  @override
  void dispose() {
    _cardAnimationController.dispose();
    _scaleAnimationController.dispose();
    _skipButtonController.dispose();
    _loveButtonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = widget.languageProvider.language;

    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(
          title: Text(currentLanguage == AppLanguage.id ? 'Swipe Nama' : 'Swipe Names'),
          elevation: 0,
        ),
        body: Center(
          child: CircularProgressIndicator(
            color: colorScheme.primary,
          ),
        ),
      );
    }

    if (_currentIndex >= _allBabyNames.length) {
      return Scaffold(
        appBar: AppBar(
          title: Text(currentLanguage == AppLanguage.id ? 'Swipe Nama' : 'Swipe Names'),
          elevation: 0,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '🎉',
                style: TextStyle(fontSize: 80),
              ),
              const SizedBox(height: 20),
              Text(
                currentLanguage == AppLanguage.id
                    ? 'Selesai!'
                    : 'All Done!',
                style: Material3TextStyles.displaySmall(colorScheme).copyWith(
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                currentLanguage == AppLanguage.id
                    ? 'Anda sudah melihat semua nama'
                    : 'You have seen all names',
                style: Material3TextStyles.bodyLarge(colorScheme).copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final currentName = _allBabyNames[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(currentLanguage == AppLanguage.id ? 'Swipe Nama' : 'Swipe Names'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: Text(
                '${_currentIndex + 1}/${_allBabyNames.length}',
                style: Material3TextStyles.labelLarge(colorScheme),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background with vibrant gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF6B9FDB),
                  const Color(0xFF4A90E2),
                  const Color(0xFF357ABD),
                ],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Main Card
          Center(
            child: GestureDetector(
              onHorizontalDragUpdate: _onCardDragUpdate,
              onHorizontalDragEnd: _onCardDragEnd,
              child: Transform.translate(
                offset: Offset(_dragX, _dragY * 0.5),
                child: Transform.rotate(
                  angle: _dragX / 1000,
                  child: Opacity(
                    opacity: 1 - (_dragX.abs() / 500).clamp(0, 1),
                    child: Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.85,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF4A7BA7),
                              const Color(0xFF2E5C8A),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Swipe indicators
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Skip indicator (Left)
                                    Opacity(
                                      opacity: _getSkipOpacity(),
                                      child: Column(
                                        children: [
                                          Icon(
                                            Icons.close_rounded,
                                            size: 32,
                                            color: Colors.red.withValues(alpha: 0.7),
                                          ),
                                          Text(
                                            currentLanguage == AppLanguage.id ? 'Skip' : 'Skip',
                                            style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                                              color: Colors.red.withValues(alpha: 0.7),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Love indicator (Right)
                                    Opacity(
                                      opacity: _getLoveOpacity(),
                                      child: Column(
                                        children: [
                                          Icon(
                                            Icons.favorite_rounded,
                                            size: 32,
                                            color: Colors.red,
                                          ),
                                          Text(
                                            currentLanguage == AppLanguage.id ? 'Suka' : 'Love',
                                            style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Name emoji and title
                              Text(
                                currentName.gender == 'boy' ? '👦' : '👧',
                                style: const TextStyle(fontSize: 48),
                              ),
                              const SizedBox(height: 12),

                              // Name
                              Text(
                                currentName.name,
                                style: Material3TextStyles.displaySmall(colorScheme).copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),

                              // Gender badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  currentName.gender == 'boy'
                                      ? (currentLanguage == AppLanguage.id ? 'Laki-laki' : 'Boy')
                                      : (currentLanguage == AppLanguage.id ? 'Perempuan' : 'Girl'),
                                  style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                                    color: colorScheme.onPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Meaning
                              Container(
                                margin: const EdgeInsets.symmetric(horizontal: 16),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      currentLanguage == AppLanguage.id ? 'Arti' : 'Meaning',
                                      style: Material3TextStyles.labelSmall(colorScheme).copyWith(
                                        color: colorScheme.onPrimary.withValues(alpha: 0.7),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      currentLanguage == AppLanguage.id
                                          ? currentName.meaning
                                          : currentName.meaning_en,
                                      style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                                        color: colorScheme.onPrimary,
                                        fontWeight: FontWeight.w500,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Origin
                              Container(
                                margin: const EdgeInsets.symmetric(horizontal: 16),
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      '🌍 ',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                    Expanded(
                                      child: Text(
                                        currentLanguage == AppLanguage.id
                                            ? currentName.origin
                                            : currentName.origin_en,
                                        style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                                          color: colorScheme.onPrimary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Detail button
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: TextButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => DetailScreen(
                                            babyName: currentName,
                                            favoritesProvider: widget.favoritesProvider,
                                            languageProvider: widget.languageProvider,
                                          ),
                                        ),
                                      );
                                    },
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 10),
                                      side: BorderSide(
                                        color: colorScheme.onPrimary,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      currentLanguage == AppLanguage.id ? 'Detail' : 'Details',
                                      style: Material3TextStyles.labelMedium(colorScheme).copyWith(
                                        color: colorScheme.onPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Action buttons (Bottom)
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Skip button
                  ScaleTransition(
                    scale: Tween<double>(begin: 1.0, end: 0.85).animate(
                      CurvedAnimation(parent: _skipButtonController, curve: Curves.elasticOut),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.orange[400]!, Colors.red[400]!],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _onSwipe(false),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Icon(Icons.close, size: 32, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Love button
                  ScaleTransition(
                    scale: Tween<double>(begin: 1.0, end: 0.85).animate(
                      CurvedAnimation(parent: _loveButtonController, curve: Curves.elasticOut),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.red[400]!, Colors.pink[400]!],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _onSwipe(true),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Icon(Icons.favorite, size: 32, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
