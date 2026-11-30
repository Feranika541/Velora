
class Book {
  final String id;
  final String title;
  final List<String> authors;
  final int? firstPublishYear;
  final int? coverId;

  Book({
    required this.id,
    required this.title,
    required this.authors,
    this.firstPublishYear,
    this.coverId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['key'] ?? '',
      title: json['title'] ?? 'Untitled',
      authors: List<String>.from(
        json['author_name'] ?? [],
      ),
      firstPublishYear: json['first_publish_year'],
      coverId: json['cover_i'],
    );
  }

  String get authorName {
    return authors.isNotEmpty
        ? authors.join(', ')
        : 'Unknown Author';
  }

  String? get coverUrl {
    if (coverId == null) return null;

    return 'https://covers.openlibrary.org/b/id/$coverId-L.jpg';
  }
}
