import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieDetailsState {
  final bool isLoading;
  final Map<String, dynamic>? movie;
  final String? error;

  MovieDetailsState({
    this.isLoading = false,
    this.movie,
    this.error,
  });
}

class OneMovieDetails extends Cubit<MovieDetailsState> {
  OneMovieDetails() : super(MovieDetailsState());

  final Dio _dio = Dio();

  Future<void> getDetails(int movieId) async {
    emit(MovieDetailsState(isLoading: true));
    try {
      final res = await _dio.get(
        'https://movies-api.accel.li/api/v2/movie_details.json',
        queryParameters: {
          'movie_id': movieId,
          'with_images': true,
          'with_cast': true,
        },
      );

      emit(MovieDetailsState(
        isLoading: false,
        movie: res.data['data']['movie'],
      ));
    } catch (e) {
      emit(MovieDetailsState(
        isLoading: false,
        error: 'Fail to load movie details'
      ));
    }
  }
}