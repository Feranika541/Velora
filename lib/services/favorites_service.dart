
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';

class FavoritesService {
  static const String _key = 'favorite_books';

  // Mengambil daftar buku favorit
  Future<List<Book>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoriteData = prefs.getStringList(_key) ?? [];

    return favoriteData
        .map((item) => Book.fromJson(jsonDecode(item)))
        .toList();
  }

  // Menambahkan buku ke favorit
  Future<void> addFavorite(Book book) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_key) ?? [];

    if (!favorites.any(
      (item) => jsonDecode(item)['key'] == book.id,
    )) {
      favorites.add(jsonEncode({
        'key': book.id,
        'title': book.title,
        'author_name': book.authors,
        'first_publish_year': book.firstPublishYear,
        'cover_i': book.coverId,
      }));

      await prefs.setStringList(_key, favorites);
    }
  }

  // Menghapus buku dari favorit
  Future<void> removeFavorite(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_key) ?? [];

    favorites.removeWhere(
      (item) => jsonDecode(item)['key'] == bookId,
    );

    await prefs.setStringList(_key, favorites);
  }
}
