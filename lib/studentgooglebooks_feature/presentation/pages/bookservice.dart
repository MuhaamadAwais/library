import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:librarystore/studentgooglebooks_feature/presentation/pages/apimodel.dart';

class Bookservice {
  Future<List<Apimodel>> fetchbooks(String query) async {
    final url = Uri.parse(
      'https://www.googleapis.com/books/v1/volumes?q=$query&maxResults=20',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data['items'] == null) {
        return [];
      }

      List items = data['items'];

      return items
          .map<Apimodel>((bookJson) => Apimodel.fromJson(bookJson))
          .toList();
    } else {
      throw Exception("Failed to load books");
    }
  }
}
