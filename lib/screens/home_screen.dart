import 'package:flutter/material.dart';
import 'package:book_finder_app/services/api_service.dart';
import 'package:book_finder_app/models/book_model.dart';
import 'package:book_finder_app/widgets/book_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();
  List<Book> books = [];
  final TextEditingController controller = TextEditingController();

  void search() async {
    if (controller.text.isEmpty) return;

    final result = await apiService.searchBooks(controller.text);

    setState(() {
      books = result;
    });
  }

  @override
  void initState() {
    super.initState();
    controller.text = "Dave Nirmit ALA";
    search();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Finder"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Search Books",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: search,
                ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                return BookTile(book: books[index]);
              },
            ),
          )
        ],
      ),
    );
  }
}