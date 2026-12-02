import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app_c20/ui/home/search_tap/repo_implements.dart';
import 'package:movies_app_c20/ui/home/search_tap/search_view_model.dart';
import '../../api/movies_api.dart';
import '../../core/cubit/movies_cubit.dart';
import '../../core/cubit/search_cubit.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../core/utils/recources/genres_loading.dart';
import '../../models/movies_model.dart';
import '../../profile/profile_cubit.dart';
import 'explore/explore_tap.dart';
import 'home_tap.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _index = 0;

  List<String> _genres = ExploreTab.defaultGenres;
  int _homeGenreIndex = 0;
  String get _homeGenre =>
      _genres.isEmpty ? 'Action' : _genres[_homeGenreIndex % _genres.length];
  String _exploreGenre = 'Action';

  late final MoviesCubit _availableCubit;
  late final MoviesCubit _homeGenreCubit;
  late final MoviesCubit _exploreCubit;
  late final SearchCubit _searchCubit;

  late final ProfileCubit _profileCubit;

  @override
  void initState() {
    super.initState();
    final api = MoviesApi();
    _availableCubit = MoviesCubit(api)..loadAvailable();
    _homeGenreCubit = MoviesCubit(api);
    _exploreCubit = MoviesCubit(api);
    _profileCubit = ProfileCubit();
    _loadGenres();
    _searchCubit = SearchCubit(MoviesRepositoryImpl(api));
  }

  Future<void> _loadGenres() async {
    try {
      final genres = await GenresLoader.load();
      if (genres.isNotEmpty) {
        _genres = genres;
      }
    } catch (_) {}
    if (!mounted) return;

    final firstGenre = _genres.isNotEmpty ? _genres.first : 'Action';
    setState(() {
      _homeGenreIndex = 0;
      _exploreGenre = firstGenre;
    });
    _homeGenreCubit.loadGenre(_homeGenre, limit: 5);

  }

  @override
  void dispose() {
    _availableCubit.close();
    _homeGenreCubit.close();
    _exploreCubit.close();
    _profileCubit.close();
    super.dispose();
    _searchCubit.close();
  }

  void _onTabTap(int i) {
    final shouldRefreshHomeGenre = _index == 0 && i != 0 && _genres.isNotEmpty;
    setState(() {
      if (shouldRefreshHomeGenre) {
        _homeGenreIndex = (_homeGenreIndex + 1) % _genres.length;
      }
      _index = i;
    });
    if (shouldRefreshHomeGenre) {
      _homeGenreCubit.loadGenre(_homeGenre, limit: 5);
    }
  }

  void _openDetails(Movie movie) {
    //movie details
  }

  Widget _buildTabState({
    required MoviesState state,
    required Widget Function(List<Movie> movies) onSuccess,
  }) {
    if (state.status == MoviesStatus.loading && state.movies.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == MoviesStatus.error && state.movies.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            state.error ??'loading error',
            style: const TextStyle(color: Colors.white),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return onSuccess(state.movies);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      // Home
      BlocBuilder<MoviesCubit, MoviesState>(
        bloc: _availableCubit,
        builder: (_, available) => BlocBuilder<MoviesCubit, MoviesState>(
          bloc: _homeGenreCubit,
          builder: (_, genre) {
            final isInitialLoading =
                available.status == MoviesStatus.loading &&
                    available.movies.isEmpty &&
                    genre.status == MoviesStatus.loading &&
                    genre.movies.isEmpty;

            if (isInitialLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final isInitialError =
                available.status == MoviesStatus.error &&
                    available.movies.isEmpty &&
                    genre.status == MoviesStatus.error &&
                    genre.movies.isEmpty;

            if (isInitialError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    available.error ?? genre.error ?? 'fail uploading movies',
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            }

            return HomeTab(
              availableMovies: available.movies,
              genreTitle: _homeGenre,
              genreMovies: genre.movies,
              onMovieTap: _openDetails,
              onSeeMore: () {
                setState(() {
                  _exploreGenre = _homeGenre;
                  _index = 2;
                });
                _exploreCubit.loadGenre(_exploreGenre);
              },
            );
          },
        ),
      ),
      // Search
      BlocBuilder<SearchCubit, SearchState>(
        bloc: _searchCubit,
        builder: (_, state) => SearchTab(
          status: state.status,
          movies: state.movies,
          error: state.error,
          onQueryChanged: _searchCubit.search,
          onRetry: _searchCubit.retry,
          onMovieTap: _openDetails,
        ),
      ),
      // Explore
      BlocBuilder<MoviesCubit, MoviesState>(
        builder: (_, state) => _buildTabState(
          state: state,
          onSuccess: (movies) => ExploreTab(
            genres: _genres,
            selectedGenre: _exploreGenre,
            movies: movies,
            onMovieTap: _openDetails,
            onGenreSelected: (g) {
              setState(() => _exploreGenre = g);
              _exploreCubit.loadGenre(g);
            },
          ),
        ),
      ),
      const SizedBox(), // Profile
    ];

    return Scaffold(
      extendBody: true,
      backgroundColor: AppColor.blackColor,
      body: IndexedStack(index: _index, children: tabs),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _index,
        onTap: _onTabTap,
      ),
    );
  }
}

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<List<String>> _icons = [
    ['assets/svg/home_un.svg', 'assets/svg/home_tap.svg'],
    ['assets/svg/search_un.svg', 'assets/svg/search_tap.svg'],
    ['assets/svg/explore_un.svg', 'assets/svg/explore_tap.svg'],
    ['assets/svg/Profile_un.svg', 'assets/svg/Profile_tap.svg'],
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColor.darkGrayColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_icons.length, (i) {
            final selected = i == currentIndex;
            return InkWell(
              onTap: () => onTap(i),
              child: SvgPicture.asset(
                selected ? _icons[i][1] : _icons[i][0],
                width: 26,
                height: 26,
                fit: BoxFit.contain,
              ),
            );
          }),
        ),
      ),
    );
  }
}


