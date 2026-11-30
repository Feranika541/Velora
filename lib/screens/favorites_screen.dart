
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/favorites_service.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favoritesService = FavoritesService();

  late Future<List<Book>> _favoritesFuture;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() {
    _favoritesFuture = _favoritesService.getFavorites();
  }

  Future<void> _removeFavorite(String bookId) async {
    await _favoritesService.removeFavorite(bookId);

    setState(() {
      _loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF211B3A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF211B3A),
        foregroundColor: const Color(0xFFE8DDF5),
        title: const Text(
          'My Favorites',
          style: TextStyle(
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FutureBuilder<List<Book>>(
        future: _favoritesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFE8DDF5),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Unable to load favorites.',
                style: TextStyle(color: Colors.white),
              ),
            );
          }

          final books = snapshot.data ?? [];

          if (books.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 55,
                    color: Color(0xFFD8CBE8),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your universe is still empty',
                    style: TextStyle(
                      color: Color(0xFFE8DDF5),
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Save your favorite stories here.',
                    style: TextStyle(
                      color: Color(0xFFC5B3DE),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];

              return Card(
                color: const Color(0xFF393052),
                margin: const EdgeInsets.only(bottom: 14),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: book.coverUrl != null
                      ? Image.network(
                          book.coverUrl!,
                          width: 55,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.menu_book,
                              color: Color(0xFFE8DDF5),
                              size: 45,
                            );
                          },
                        )
                      : const Icon(
                          Icons.menu_book,
                          color: Color(0xFFE8DDF5),
                          size: 45,
                        ),
                  title: Text(
                    book.title,
                    style: const TextStyle(
                      color: Color(0xFFE8DDF5),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    book.authorName,
                    style: const TextStyle(
                      color: Color(0xFFC5B3DE),
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.favorite,
                      color: Color(0xFFE7AFCB),
                    ),
                    onPressed: () => _removeFavorite(book.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
