class Book {
  final String id;
  final String title;
  final String? author;
  final double? rating;
  final String? thumbnailUrl;

  Book({
    required this.id,
    required this.title,
    this.author,
    this.rating,
    this.thumbnailUrl,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};
    
    return Book(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? 'Без названия',
      author: volumeInfo['authors'] != null && volumeInfo['authors'].isNotEmpty
          ? volumeInfo['authors'][0]
          : 'Автор неизвестен',
      rating: volumeInfo['averageRating']?.toDouble(),
      thumbnailUrl: volumeInfo['imageLinks']?['thumbnail'],
    );
  }
}