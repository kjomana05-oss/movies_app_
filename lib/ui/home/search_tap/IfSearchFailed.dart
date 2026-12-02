import '../../../models/movies_model.dart';

class IfSearchFailed implements Exception {
  final String message;
  IfSearchFailed(this.message);

  @override
  String toString() => message;
}
abstract class MoviesRepository {
  Future<List<Movie>> searchMovies(String query);
}