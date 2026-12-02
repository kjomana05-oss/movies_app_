import 'package:dio/dio.dart';
import 'package:movies_app_c20/ui/home/search_tap/IfSearchFailed.dart';
import '../../../api/movies_api.dart';
import '../../../models/movies_model.dart';
//first time writing repo just  to enhance my code
class MoviesRepositoryImpl implements MoviesRepository {
  final MoviesApi _api;

  MoviesRepositoryImpl(this._api);

  @override
  Future<List<Movie>> searchMovies(String query) async {
    try {
      final response = await _api.getSearch(query: query);
      return response.data?.movies ?? [];
    } on DioException
    catch (e) {
      throw IfSearchFailed(e.message ?? 'Network error');
    }
  }
}