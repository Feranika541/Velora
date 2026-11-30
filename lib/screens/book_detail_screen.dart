import '../services/book_api.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/book.dart';
import '../services/favorites_service.dart';

class BookDetailScreen extends StatefulWidget {
  final Book book;

  const BookDetailScreen({
    super.key,
    required this.book,
  });

  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends State<BookDetailScreen> {
  final FavoritesService _favoritesService = FavoritesService();
  bool _isFavorite = false;

  final BookApi _bookApi = BookApi();
  late Future<String?> _descriptionFuture;

  static const Color background = Color(0xFF241C3D);
  static const Color lavender = Color(0xFFD6C5E9);

  @override
  void initState() {
    super.initState();
    _checkFavorite();

    _descriptionFuture = _bookApi.getBookDescription(
      widget.book.id
      );
  }

  Future<void> _checkFavorite() async {
    final favorites = await _favoritesService.getFavorites();

    if (!mounted) return;

    setState(() {
      _isFavorite = favorites.any(
        (book) => book.id == widget.book.id,
      );
    });
  }

  Future<void> _toggleFavorite() async {
    if (_isFavorite) {
      await _favoritesService.removeFavorite(widget.book.id);
    } else {
      await _favoritesService.addFavorite(widget.book);
    }

    await _checkFavorite();
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        iconTheme: const IconThemeData(color: lavender),
        title: const Text(
          'Book Details',
          style: TextStyle(
            color: lavender,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              _isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.pinkAccent,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 15),



            if (book.coverUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: book.coverUrl!,
                  width: 210,
                  height: 310,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      const SizedBox(
                    width: 210,
                    height: 310,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(
                    Icons.menu_book,
                    size: 100,
                    color: lavender,
                  ),
                ),
              )
            else
              const Icon(
                Icons.menu_book,
                size: 150,
                color: lavender,
              ),

            const SizedBox(height: 30),

            Text(
              book.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: lavender,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              book.authorName,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3B3155),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About This Book',
                    style: TextStyle(
                      color: lavender,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    'Title: ${book.title}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Author: ${book.authorName}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'First Published: ${book.firstPublishYear ?? 'Unknown'}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
const SizedBox(height: 20),

// Book Description
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: const Color(0xFF3B3155),
    borderRadius: BorderRadius.circular(16),
  ),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Book Description',
        style: TextStyle(
          color: lavender,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 15),

      FutureBuilder<String?>(
        future: _descriptionFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: lavender,
              ),
            );
          }

          if (snapshot.hasError) {
            return const Text(
              'Unable to load book description.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            );
          }

          final description = snapshot.data;

          if (description == null ||
              description.trim().isEmpty) {
            return const Text(
              'Description is not available for this book.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            );
          }

          return Text(
            description,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.7,
            ),
          );
        },
      ),
    ],
  ),
),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _toggleFavorite,
                icon: Icon(
                  _isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                ),
                label: Text(
                  _isFavorite
                      ? 'Remove from Favorites'
                      : 'Add to Favorites',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: lavender,
                  foregroundColor: background,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
