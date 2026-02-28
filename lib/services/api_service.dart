import 'package:book_finder_app/models/book_model.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:book_finder_app/models/book_model.dart';

class ApiService {
  Future<List<Book>> searchBooks(String query) async {
    final url = "https://openlibrary.org/search.json?q=$query";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List books = data['docs'];
      return books.map((e) => Book.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load books");
    }
  }
}