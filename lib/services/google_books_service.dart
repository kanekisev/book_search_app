import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/book.dart';

class GoogleBooksService {
  Future<List<Book>> searchBooks(String query) async {
    if (query.isEmpty) return [];

    try {
      // Open Library API search endpoint
      final response = await http.get(
        Uri.parse('https://openlibrary.org/search.json?q=$query&limit=20'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final docs = data['docs'] as List? ?? [];
        
        return docs.map((doc) {
          // Получаем ID обложки
          final coverId = doc['cover_i'] as int?;
          String? thumbnailUrl;
          if (coverId != null) {
            thumbnailUrl = 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
          }
          
          double? rating;
          if (doc['ratings_average'] != null) {
            rating = (doc['ratings_average'] as num).toDouble();
          } else {
            rating = 4.0;
          }
          
          // Получаем автора
          String author = 'Автор неизвестен';
          if (doc['author_name'] != null && doc['author_name'].isNotEmpty) {
            author = doc['author_name'][0];
          }
          
          return Book(
            id: doc['key']?.toString() ?? '',
            title: doc['title'] ?? 'Без названия',
            author: author,
            rating: rating,
            thumbnailUrl: thumbnailUrl,
          );
        }).toList();
      } else {
        throw Exception('Ошибка: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Ошибка загрузки книг: $e');
    }
  }
}