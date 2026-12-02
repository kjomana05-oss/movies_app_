import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/movies_model.dart';
import '../../ui/home/search_tap/IfSearchFailed.dart';

enum SearchStatus { initial, loading, success, error }

class SearchState {
  final SearchStatus status;
  final List<Movie> movies;
  final String? error;
  final String query;

  const SearchState({
    this.status = SearchStatus.initial,
    this.movies = const [],
    this.error,
    this.query = '',
  });

  SearchState copyWith({
    SearchStatus? status,
    List<Movie>? movies,
    String? error,
    bool clearError = false,
    String? query,
  }) {
    return SearchState(
      status: status ?? this.status,
      movies: movies ?? this.movies,
      error: clearError ? null : (error ?? this.error),
      query: query ?? this.query,
    );
  }
}

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final MoviesRepository _repository;

  static const Duration _debounceDuration = Duration(milliseconds: 500);
  static const int _minQueryLength = 2;

  Timer? _debounce;
  int _requestId = 0;
  String _lastFetchedQuery = '';

  void search(String rawQuery) {
    _debounce?.cancel();
    final query = rawQuery.trim();

    if (query.isEmpty) {
      _requestId++;
      _lastFetchedQuery = '';
      emit(const SearchState());
      return;
    }

    if (query.length < _minQueryLength) {
      _requestId++;
      emit(state.copyWith(
        status: SearchStatus.initial,
        movies: const [],
        query: query,
        clearError: true,
      ));
      return;
    }

    if (query == _lastFetchedQuery && state.status == SearchStatus.success) {
      return;
    }

    emit(state.copyWith(
      status: SearchStatus.loading,
      query: query,
      clearError: true,
    ));

    _debounce = Timer(_debounceDuration, () => _fetch(query));
  }

  Future<void> retry() async {
    final currentQuery = state.query.trim();
    if (currentQuery.length < _minQueryLength) return;
    _debounce?.cancel();
    await _fetch(currentQuery);
  }

  void clear() {
    _debounce?.cancel();
    _requestId++;
    _lastFetchedQuery = '';
    emit(const SearchState());
  }

  Future<void> _fetch(String query) async {
    final int requestToken = ++_requestId;

    try {
      final movies = await _repository.searchMovies(query);
      if (requestToken != _requestId || isClosed) return;

      _lastFetchedQuery = query;
      emit(state.copyWith(
        status: SearchStatus.success,
        movies: movies,
        query: query,
        clearError: true,
      ));
    } on IfSearchFailed catch (e) {
      if (requestToken != _requestId || isClosed) return;

      emit(state.copyWith(
        status: SearchStatus.error,
        query: query,
        error: e.message,
      ));
    } catch (_) {
      if (requestToken != _requestId || isClosed) return;

      emit(state.copyWith(
        status: SearchStatus.error,
        query: query,
        error: 'Something went wrong',
      ));
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}