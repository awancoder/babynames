import 'package:flutter/material.dart';
import '../config/material3_text_styles.dart';
import '../models/baby_name.dart';
import '../providers/favorites_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/strings.dart';
import '../widgets/decorative_blobs.dart';
import '../widgets/empty_state.dart';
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
  final int _itemsPerPage = 15;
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
          child: CircularProgressIndicator(color: colorScheme.primary),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Playful hero header
            SliverAppBar(
              expandedHeight: 220,
              pinned: true,
              backgroundColor: colorScheme.primary,
              elevation: 0,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            colorScheme.primary,
                            colorScheme.tertiary.withValues(alpha: 0.85),
                          ],
                        ),
                      ),
                    ),
                    DecorativeBlobs(
                      primary: colorScheme.onPrimary,
                      secondary: colorScheme.onPrimary,
                    ),
                    SafeArea(
                      bottom: false,
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 24,
                          right: 24,
                          top: 20,
                          bottom: 12,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '👋 ${currentLanguage == AppLanguage.id ? 'Selamat Datang' : 'Welcome'}',
                              style: Material3TextStyles.labelLarge(colorScheme)
                                  .copyWith(
                                    color: colorScheme.onPrimary.withValues(
                                      alpha: 0.9,
                                    ),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Text(
                                  '👶',
                                  style: TextStyle(fontSize: 46),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    Strings.getAppTitle(currentLanguage),
                                    style:
                                        Material3TextStyles.displayMedium(
                                          colorScheme,
                                        ).copyWith(
                                          color: colorScheme.onPrimary,
                                          fontWeight: FontWeight.w900,
                                          height: 1.1,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: colorScheme.onPrimary.withValues(
                                  alpha: 0.18,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '✨ ${Strings.getSubtitle(currentLanguage)}',
                                style:
                                    Material3TextStyles.bodySmall(
                                      colorScheme,
                                    ).copyWith(
                                      color: colorScheme.onPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '📊 ${currentLanguage == AppLanguage.id ? 'Total Nama' : 'Total Names'}: ${_allBabyNames.length}',
                              style: Material3TextStyles.bodySmall(colorScheme)
                                  .copyWith(
                                    color: colorScheme.onPrimary.withValues(
                                      alpha: 0.9,
                                    ),
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Search and filter section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        _resetPagination();
                      },
                      decoration: InputDecoration(
                        hintText: Strings.getSearchHint(currentLanguage),
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  _resetPagination();
                                },
                                child: const Icon(Icons.close_rounded),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _buildFilterChip(
                          context: context,
                          label: Strings.getFilterAll(currentLanguage),
                          value: 'all',
                        ),
                        const SizedBox(width: 10),
                        _buildFilterChip(
                          context: context,
                          label: Strings.getFilterMale(currentLanguage),
                          value: 'boy',
                        ),
                        const SizedBox(width: 10),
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

            // Names list
            if (_displayedNames.isEmpty && !_isLoading)
              SliverFillRemaining(
                child: Center(
                  child: EmptyState(
                    emoji: '🔎',
                    title: Strings.getNotFound(currentLanguage),
                    subtitle: Strings.getTryOtherKeyword(currentLanguage),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final name = _displayedNames[index];
                    final isFavorite = widget.favoritesProvider.isFavorite(
                      name.id,
                    );
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: NameCard(
                        babyName: name,
                        isFavorite: isFavorite,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailScreen(
                                babyName: name,
                                favoritesProvider: widget.favoritesProvider,
                                languageProvider: widget.languageProvider,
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
                  }, childCount: _displayedNames.length),
                ),
              ),
          ],
        ),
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
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(999),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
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
              fontWeight: FontWeight.w800,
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
            child: Text(currentLanguage == AppLanguage.id ? 'Batal' : 'Cancel'),
          ),
          FilledButton(
            onPressed: () {
              widget.favoritesProvider.toggleFavorite(name.id);
              setState(() {});
              Navigator.pop(context);
            },
            child: Text(currentLanguage == AppLanguage.id ? 'Hapus' : 'Delete'),
          ),
        ],
      ),
    );
  }
}
