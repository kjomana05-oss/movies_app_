import 'movies_model.dart';

class MoviesResponse {
  final String? status;
  final String? statusMessage;
  final MoviesData? data;

  MoviesResponse({this.status, this.statusMessage, this.data});

  factory MoviesResponse.fromJson(Map<String, dynamic> json) => MoviesResponse(
    status: json['status'],
    statusMessage: json['status_message'],
    data: json['data'] == null ? null : MoviesData.fromJson(json['data']),
  );
}

class MoviesData {
  final int? movieCount;
  final List<Movie> movies;
  MoviesData({this.movieCount, this.movies = const []});

  factory MoviesData.fromJson(Map<String, dynamic> json) => MoviesData(
    movieCount: json['movie_count'],
    movies: (json['movies'] as List? ?? [])
        .map((e) => Movie.fromJson(e))
        .toList(),
  );
}