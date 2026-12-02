import 'package:flutter_bloc/flutter_bloc.dart';
import '../../api/movies_api.dart';
import '../../models/movies_model.dart';
import '../../models/movies_response.dart';

enum MoviesStatus { loading, success, error }

class MoviesState {
  final MoviesStatus status;
  final List<Movie> movies;
  final String? error;

  const MoviesState({
    this.status = MoviesStatus.loading,
    this.movies = const [],
    this.error,
  });
}

class MoviesCubit extends Cubit<MoviesState> {
  MoviesCubit(this._api) : super(const MoviesState());

  final MoviesApi _api;
  int _requestId = 0;

  // Available Now
  Future<void> loadAvailable({int limit = 10}) =>
      _load(() => _api.getAvailableNow(limit: limit));

  //  genre
  Future<void> loadGenre(String genre, {int limit = 20}) =>
      _load(() => _api.getMoviesByGenre(genre: genre, limit: limit));

  Future<void> _load(Future<MoviesResponse> Function() request) async {
    final id = ++_requestId;
    emit(MoviesState(status: MoviesStatus.loading, movies: state.movies));
    try {
      final res = await request();
      if (id != _requestId || isClosed) return;
      emit(MoviesState(
        status: MoviesStatus.success,
        movies: res.data?.movies ?? [],
      ));
    } catch (e) {
      if (id != _requestId || isClosed) return;
      emit(MoviesState(
        status: MoviesStatus.error,
        movies: state.movies,
        error: e.toString(),
      ));
    }
  }
}