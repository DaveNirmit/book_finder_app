class Book {
  final String title;
  final String author;
  final String coverId;

  Book({
    required this.title,
    required this.author,
    required this.coverId,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'No Title',
      author: (json['author_name'] != null &&
          json['author_name'].isNotEmpty)
          ? json['author_name'][0]
          : 'Unknown Author',
      coverId: json['cover_i']?.toString() ?? '',
    );
  }
}