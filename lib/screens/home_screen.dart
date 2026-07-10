import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';
import '../widgets/name_card.dart';
import '../database/baby_names_repository.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final FavoritesProvider favoritesProvider;
  final ThemeProvider themeProvider;
  final LanguageProvider languageProvider;

  const HomeScreen({
    super.key,
    required this.favoritesProvider,
    required this.themeProvider,
    required this.languageProvider,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _searchController;
  late ScrollController _scrollController;
  String _selectedGender = 'all';
  late BabyNamesRepository _repository;
  List<BabyName> _allBabyNames = [];
  List<BabyName> _displayedNames = [];
  bool _isLoading = true;
  int _itemsPerPage = 15;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
    _repository = BabyNamesRepository();
    _scrollController.addListener(_onScroll);
    _loadBabyNames();
  }

  Future<void> _loadBabyNames() async {
    try {
      await _repository.initialize();
      final names = await _repository.getAllBabyNames();
      // Set data dan loading state dulu, baru panggil _loadNextPage()
      // SETELAH setState selesai agar tidak ada "name not found" flash.
      setState(() {
        _allBabyNames = names;
        _currentPage = 0;
        _isLoading = false;
      });
      // Dipanggil di luar setState agar tidak race dengan loading state
      _loadNextPage();
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _loadNextPage() {
    final filtered = _getFilteredNames();
    final startIndex = _currentPage * _itemsPerPage;
    final endIndex = (startIndex + _itemsPerPage).clamp(0, filtered.length);

    if (startIndex >= filtered.length) return;

    setState(() {
      _displayedNames.addAll(filtered.sublist(startIndex, endIndex));
      _currentPage++;
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 500) {
      _loadNextPage();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  List<BabyName> _getFilteredNames() {
    final query = _searchController.text.toLowerCase();
    return _allBabyNames.where((name) {
      final matchesSearch =
          name.name.toLowerCase().contains(query) ||
              name.meaning.toLowerCase().contains(query);
      final matchesGender =
_selectedGender == 'all' || name.gender == _selectedGender;
      return matchesSearch && matchesGender;
    }).toList();
  }

  void _resetPagination() {
    setState(() {
      _displayedNames = [];
      _currentPage = 0;
    });
    _loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final currentLanguage = widget.languageProvider.language;

    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: colorScheme.primary,
          ),
        ),
      );
    }

    final filteredNames = _getFilteredNames();

    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Modern Header with Gradient
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: colorScheme.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  // Gradient Background
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          colorScheme.primary,
                          colorScheme.primary.withValues(alpha: 0.85),
                        ],
                      ),
                    ),
                  ),
                  // Decorative Circles
                  Positioned(
                    top: -30,
                    right: -20,
                    child: Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colorScheme.onPrimary.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: -40,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colorScheme.onPrimary.withValues(alpha: 0.06),
                      ),
                    ),
                  ),
                  // Main Content
                  Padding(
                    padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Greeting with emoji
                        Text(
                          '👋 ${currentLanguage == AppLanguage.id ? 'Selamat Datang' : 'Welcome'}',
                          style: Material3TextStyles.labelLarge(colorScheme).copyWith(
                            color: colorScheme.onPrimary.withValues(alpha: 0.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        // Main Title
                        Row(
                          children: [
                            Text(
                              '👶',
                              style: const TextStyle(fontSize: 40),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    Strings.getAppTitle(currentLanguage),
                                    style: Material3TextStyles.displayMedium(colorScheme).copyWith(
                                      color: colorScheme.onPrimary,
                                      fontWeight: FontWeight.bold,
                                      height: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        // Subtitle dengan styling lebih menarik
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.onPrimary.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '✨ ${Strings.getSubtitle(currentLanguage)}',
                            style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                              color: colorScheme.onPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Total Names Counter
                        Text(
                          '📊 ${currentLanguage == AppLanguage.id ? 'Total Nama' : 'Total Names'}: ${_allBabyNames.length}',
                          style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                            color: colorScheme.onPrimary.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search and Filter Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Column(
                children: [
                  // Search TextField using Material 3 input
                  TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      _resetPagination();
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari nama atau arti...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? GestureDetector(
                              onTap: () {
                                _searchController.clear();
                                _resetPagination();
                              },
                              child: const Icon(Icons.close),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Gender Filter Chips (Material 3 style)
                  Row(
                    children: [
                      _buildFilterChip(
                        context: context,
                        label: Strings.getFilterAll(currentLanguage),
                        value: 'all',
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        context: context,
                        label: Strings.getFilterMale(currentLanguage),
                        value: 'boy',
                      ),
                      const SizedBox(width: 12),
                      _buildFilterChip(
                        context: context,
                        label: Strings.getFilterFemale(currentLanguage),
                        value: 'girl',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Names List
          if (_displayedNames.isEmpty && !_isLoading)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '🔎',
                      style: TextStyle(fontSize: 60),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      Strings.getNotFound(currentLanguage),
                      style: Material3TextStyles.titleMedium(colorScheme).copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      Strings.getTryOtherKeyword(currentLanguage),
                      style: Material3TextStyles.bodySmall(colorScheme).copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final name = _displayedNames[index];
                    final isFavorite =
                        widget.favoritesProvider.isFavorite(name.id);
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 4,
                      ),
                      child: NameCard(
                        babyName: name,
                        isFavorite: isFavorite,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(
                                babyName: name,
                                favoritesProvider:
                                    widget.favoritesProvider,
                                languageProvider:
                                    widget.languageProvider,
                              ),
                            ),
                          );
                        },
                        onFavoriteTap: () {
                          if (widget.favoritesProvider.isFavorite(name.id)) {
                            _showRemoveFavoriteConfirmation(context, name);
                          } else {
                            widget.favoritesProvider.toggleFavorite(name.id);
                            setState(() {});
                          }
                        },
                        languageProvider: widget.languageProvider,
                      ),
                    );
                  },
                  childCount: _displayedNames.length,
                ),
              ),
            ),

        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required BuildContext context,
    required String label,
    required String value,
  }) {
    final isSelected = _selectedGender == value;
    final colorScheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedGender = value;
          });
          _resetPagination();
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              width: isSelected ? 2 : 1.5,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Text(
            label,
            style: Material3TextStyles.labelMedium(colorScheme).copyWith(
              color: isSelected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              fontSize: isSelected ? 14 : 13,
            ),
          ),
        ),
      ),
    );
  }

  void _showRemoveFavoriteConfirmation(BuildContext context, BabyName name) {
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
              ? 'Apakah Anda yakin ingin menghapus ${name.name} dari favorit?'
              : 'Are you sure you want to remove ${name.name} from favorites?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              currentLanguage == AppLanguage.id ? 'Batal' : 'Cancel',
            ),
          ),
          FilledButton(
            onPressed: () {
              widget.favoritesProvider.toggleFavorite(name.id);
              setState(() {});
              Navigator.pop(context);
            },
            child: Text(
              currentLanguage == AppLanguage.id ? 'Hapus' : 'Delete',
            ),
          ),
        ],
      ),
    );
  }
}
