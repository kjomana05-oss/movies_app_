import 'package:flutter_bloc/flutter_bloc.dart';
import '../../api/movies_api.dart';
import '../../models/movies_model.dart';
import '../../models/movies_postman.dart';

enum DetailsStatus { loading, success, error }

class DetailsState {
  final DetailsStatus status;
  final MovieDetails? movie;
  final List<Movie> similar;
  final String? error;

  const DetailsState({
    this.status = DetailsStatus.loading,
    this.movie,
    this.similar = const [],
    this.error,
  });
}

class DetailsCubit extends Cubit<DetailsState> {
  DetailsCubit(this._api) : super(const DetailsState());

  final MoviesApi _api;

  Future<void> load(int movieId) async {
    emit(const DetailsState(status: DetailsStatus.loading));
    try {
      final detailsFuture = _api.getMovieDetails(movieId);
      final suggestionsFuture = _api.getSuggestions(movieId);
      final details = await detailsFuture;
      final similar = await suggestionsFuture;
      if (isClosed) return;
//error
      final movie = details.data?.movie;
      if (movie == null) {
        emit(DetailsState(
          status: DetailsStatus.error,
          error: details.statusMessage ?? 'Movie not found',
        ));
        return;
      }
      //success
      emit(DetailsState(
        status: DetailsStatus.success,
        movie: movie,
        similar: similar.data?.movies ?? [],
      ));
    } catch (e) {
      if (isClosed) return;
      emit(DetailsState(status: DetailsStatus.error, error: e.toString()));
    }
  }
}