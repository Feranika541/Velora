
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class BookApi {
  static const String baseUrl = 'https://openlibrary.org';

  // Mencari buku berdasarkan kata kunci
  Future<List<Book>> searchBooks(
    String query, {
    int limit = 20,
  }) async {
    if (query.trim().isEmpty) {
      return [];
    }

    final url = Uri.parse(
      '$baseUrl/search.json?q=${Uri.encodeQueryComponent(query)}&limit=$limit',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> docs = data['docs'] ?? [];

        return docs
            .map((item) => Book.fromJson(item))
            .where((book) => book.id.isNotEmpty)
            .toList();
      } else {
        throw Exception(
          'Failed to load books: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching books: $e');
    }
  }

  // Mengambil sinopsis berdasarkan ID buku
  Future<String?> getBookDescription(String bookId) async {
    try {
      final url = Uri.parse('$baseUrl$bookId.json');

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final description = data['description'];

        if (description is String) {
          return description;
        }

        if (description is Map<String, dynamic>) {
          return description['value']?.toString();
        }

        return null;
      } else {
        throw Exception(
          'Failed to load book description: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching book description: $e');
    }
  }
}
