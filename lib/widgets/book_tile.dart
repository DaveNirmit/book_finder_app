import 'package:flutter/material.dart';
import 'package:book_finder_app/models/book_model.dart';

class BookTile extends StatelessWidget {
  final Book book;

  const BookTile({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    String coverUrl = "";

    if (book.coverId.isNotEmpty) {
      coverUrl =
      "https://covers.openlibrary.org/b/id/${book.coverId}-M.jpg";
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: coverUrl.isNotEmpty
            ? Image.network(coverUrl, width: 50, fit: BoxFit.cover)
            : const Icon(Icons.book),
        title: Text(book.title),
        subtitle: Text(book.author),
      ),
    );
  }
}