import 'book_detail_screen.dart';
import 'favorites_screen.dart';
import '../services/favorites_service.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/book.dart';
import '../services/book_api.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final FavoritesService _favoritesService = FavoritesService();

Set<String> _favoriteIds = {};

Future<void> _loadFavoriteIds() async {
  final favorites = await _favoritesService.getFavorites();

  if (!mounted) return;

  setState(() {
    _favoriteIds = favorites.map((book) => book.id).toSet();
  });
}

Future<void> _toggleFavorite(Book book) async {
  if (_favoriteIds.contains(book.id)) {
    await _favoritesService.removeFavorite(book.id);
  } else {
    await _favoritesService.addFavorite(book);
  }

  await _loadFavoriteIds();
}
  final BookApi _bookApi = BookApi();
  final TextEditingController _searchController =
      TextEditingController();

  List<Book> books = [];
  bool isLoading = false;
  String? errorMessage;

  final List<String> categories = [
    'Fantasy',
    'Romance',
    'Mystery',
    'Fiction',
  ];

  @override
  void initState() {
    super.initState();
    searchBooks('fantasy');
    _loadFavoriteIds();
  }

  Future<void> searchBooks(String query) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final result = await _bookApi.searchBooks(query);

      if (!mounted) return;

      setState(() {
        books = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load books. Please try again.';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFF211B3A);
    const lavender = Color(0xFFD8CBE8);
    const muted = Color(0xFFC5B3DE);

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
  backgroundColor: background,
  elevation: 0,
  title: const Text(
    'V E L O R A',
    style: TextStyle(
      color: lavender,
      fontSize: 17,
      letterSpacing: 3,
      fontWeight: FontWeight.bold,
    ),
  ),
  centerTitle: false,
  iconTheme: const IconThemeData(color: lavender),

  actions: [
    IconButton(
      tooltip: 'My Favorites',
      icon: const Icon(
        Icons.favorite_border,
        color: lavender,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const FavoritesScreen(),
          ),
        ).then((_) {
          _loadFavoriteIds();
        });
      },
    ),
  ],
),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 22),

              const Text(
                'Explore the Universe',
                style: TextStyle(
                  color: lavender,
                  fontSize: 29,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Find your next story among the stars.',
                style: TextStyle(
                  color: muted,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 25),

              // Search field
              TextField(
                controller: _searchController,
                style: const TextStyle(color: lavender),
                onSubmitted: (value) {
                  searchBooks(value);
                },
                decoration: InputDecoration(
                  hintText: 'Search books or authors...',
                  hintStyle: const TextStyle(color: muted),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: muted,
                  ),
                  filled: true,
                  fillColor: const Color(0xFF393052),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: lavender,
                    ),
                    onPressed: () {
                      searchBooks(_searchController.text);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // Categories
              SizedBox(
                height: 38,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return GestureDetector(
                      onTap: () {
                        _searchController.text = category;
                        searchBooks(category);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF393052),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: muted.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Text(
                          category,
                          style: const TextStyle(
                            color: lavender,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Discover Stories',
                style: TextStyle(
                  color: lavender,
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),

             const SizedBox(height: 15),

Expanded(
  child: _buildBookContent(),
),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookContent() {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFD8CBE8),
        ),
      );
    }

    if (errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off,
              color: Color(0xFFD8CBE8),
              size: 40,
            ),
            const SizedBox(height: 12),
            Text(
              errorMessage!,
              style: const TextStyle(
                color: Color(0xFFD8CBE8),
              ),
              textAlign: TextAlign.center,
            ),
            TextButton(
              onPressed: () => searchBooks(
                _searchController.text.isEmpty
                    ? 'fantasy'
                    : _searchController.text,
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(color: Color(0xFFD8CBE8)),
              ),
            ),
          ],
        ),
      );
    }

    if (books.isEmpty) {
      return const Center(
        child: Text(
          'No books found.',
          style: TextStyle(color: Color(0xFFD8CBE8)),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 20),
      gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 

            MediaQuery.of(context).size.width >= 1200
                ? 5
                : MediaQuery.of(context).size.width >= 800
                    ? 4
                    : MediaQuery.of(context).size.width >= 600
                        ? 3
                       : 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 20,
        childAspectRatio: 0.62,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
Expanded(
  child: GestureDetector(
    onTap: () {
      debugPrint('BUKU DIKLIK: ${book.title}');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BookDetailScreen(
            book: book,
          ),
        ),
      );
    },
    child: Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF393052),
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: book.coverUrl != null
          ? CachedNetworkImage(
              imageUrl: book.coverUrl!,
              fit: BoxFit.cover,
              placeholder: (_, __) => const Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFD8CBE8),
                ),
              ),
              errorWidget: (_, __, ___) => const Icon(
                Icons.menu_book,
                color: Color(0xFFD8CBE8),
                size: 40,
              ),
            )
          : const Icon(
              Icons.menu_book,
              color: Color(0xFFD8CBE8),
              size: 40,
            ),
    ),
  ),
),

            Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFF3EAF8),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              book.authorName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFC5B3DE),
                fontSize: 11,
                
              ),
            ),
            const SizedBox(height: 5),

            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Icon(
                  _favoriteIds.contains(book.id)
                  ? Icons.favorite
                  :Icons.favorite_border,
              color: _favoriteIds.contains(book.id)
              ?Colors.pinkAccent
              : const Color(0xFFD8CBEB),
                ),
                onPressed: () {
                  _toggleFavorite(book);
                }
                ))
          ],
        );
      },
    );
  }
}
