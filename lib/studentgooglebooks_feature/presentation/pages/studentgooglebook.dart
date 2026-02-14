import 'package:flutter/material.dart';
import 'package:librarystore/studentgooglebooks_feature/presentation/pages/apimodel.dart';
import 'package:librarystore/studentgooglebooks_feature/presentation/pages/bookservice.dart';
import 'package:url_launcher/url_launcher.dart';

class Studentgooglebook extends StatefulWidget {
  const Studentgooglebook({super.key});

  @override
  State<Studentgooglebook> createState() => _StudentgooglebookState();
}

class _StudentgooglebookState extends State<Studentgooglebook> {
  final TextEditingController searchController = TextEditingController();
  Future<List<Apimodel>>? booksFuture;

  @override
  void initState() {
    super.initState();
    booksFuture = Bookservice().fetchbooks("subject:fiction");
  }

  void searchBooks() {
    setState(() {
      booksFuture = Bookservice().fetchbooks(searchController.text.trim());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Google Books")),
      body: Column(
        children: [
          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search Books...",
                suffixIcon: IconButton(
                  icon: Icon(Icons.search),
                  onPressed: searchBooks,
                ),
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => searchBooks(),
            ),
          ),

          /// 📚 BOOK LIST
          Expanded(
            child: FutureBuilder<List<Apimodel>>(
              future: booksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error loading books"));
                }

                final books = snapshot.data ?? [];

                if (books.isEmpty) {
                  return Center(child: Text("No books found"));
                }

                return ListView.builder(
                  itemCount: books.length,
                  itemBuilder: (context, index) {
                    final book = books[index];

                    return ListTile(
                      leading: book.thumbnail.isNotEmpty
                          ? Image.network(book.thumbnail)
                          : Icon(Icons.book),
                      title: Text(book.title),
                      subtitle: Text(book.author),
                      onTap: () async {
                        if (book.previewLink.isNotEmpty) {
                          final Uri url = Uri.parse(book.previewLink);
                          if (!await launchUrl(
                            url,
                            mode: LaunchMode.externalApplication,
                          )) {
                            throw Exception("Could not launch");
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Preview not available")),
                            );
                          }
                        }
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
