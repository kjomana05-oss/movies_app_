class Movie {
  final int id;
  final String title;
  final double rating;
  final String imageUrl;

  const Movie({
    required this.id,
    required this.title,
    required this.rating,
    required this.imageUrl,
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
    id: json['id']??0,
    title: json['title'] ?? '',
    rating: (json['rating'] ?? 0).toDouble(),
    imageUrl: json['medium_cover_image'] ?? '',
  );
}