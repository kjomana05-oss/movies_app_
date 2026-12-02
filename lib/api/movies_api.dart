import 'package:dio/dio.dart';
import '../models/movies_postman.dart';
import '../models/movies_response.dart';
class MoviesApi {
  final Dio dio = Dio();
  final String baseUrl = "https://movies-api.accel.li";
  static const String listMoviesPath = "/api/v2/list_movies.json";
  static const String movieDetailsPath = "/api/v2/movie_details.json";
  static const String movieSuggestionsPath = "/api/v2/movie_suggestions.json";

  MoviesApi() {
    dio.options = BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: const Duration(seconds: 30),
      connectTimeout: const Duration(seconds: 30),
    );
  }

  Future<MoviesResponse> getAvailableNow({int limit = 10}) async {
    Response response = await dio.get(
      listMoviesPath,
      queryParameters: {"sort_by": "date_added", "limit": limit},
    );
    return MoviesResponse.fromJson(response.data);
  }
//genre(movies category)
  Future<MoviesResponse> getMoviesByGenre({
    required String genre,
    int limit = 20,
    int page = 1,
  }) async {
    Response response = await dio.get(listMoviesPath,
      queryParameters: {"genre": genre, "limit": limit, "page": page},
    );
    return MoviesResponse.fromJson(response.data);
  }
  // Search
  Future<MoviesResponse> getSearch({required String query}) async {
    Response response = await dio.get(listMoviesPath,
      queryParameters: {"query_term": query},
    );
    return MoviesResponse.fromJson(response.data);
  }

  // Movie Details
  Future<MovieDetailsResponse> getMovieDetails(int movieId) async {
    Response response = await dio.get(movieDetailsPath,
      queryParameters: {
        "movie_id": movieId,
        "with_images": true,
        "with_cast": true,
      },
    );
    return MovieDetailsResponse.fromJson(response.data);
  }

  // Similar inside movie details screen
  Future<MoviesResponse> getSuggestions(int movieId) async {
    Response response = await dio.get(movieSuggestionsPath,
      queryParameters: {"movie_id": movieId},
    );
    return MoviesResponse.fromJson(response.data);
  }
}