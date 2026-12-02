import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/recources/app_colors.dart';
import 'package:movies_app_c20/models/movies_model.dart';
import 'package:movies_app_c20/ui/home/movie_card.dart';

class ExploreTab extends StatelessWidget {
  //زودتهم من الفايل اللي حطيته ف الassets
  static const defaultGenres = [
    'Action', 'Adventure', 'Animation', 'Biography', 'Comedy', 'Crime', 'Documentary',
    'Drama', 'Family', 'Fantasy', 'Film-Noir', 'Game-Show', 'History', 'Horror', 'Music', 'Musical',
    'Mystery', 'News', 'Reality-TV', 'Romance', 'Sci-Fi', 'Sport', 'Talk-Show', 'Thriller', 'War', 'Western',
  ];

  final List<String> genres;
  final String selectedGenre;
  final ValueChanged<String> onGenreSelected;
  final List<Movie> movies;
  final void Function(Movie)? onMovieTap;

  const ExploreTab({
    super.key,
    this.genres = defaultGenres,
    required this.selectedGenre,
    required this.onGenreSelected,
    this.movies = const [],
    this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        spacing: 12,
        children: [
          SizedBox(
            height: 42,
            //category listview
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: genres.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final selected = genres[i] == selectedGenre;
                return GestureDetector(
                  onTap: () => onGenreSelected(genres[i]),
                  //category style
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    decoration: BoxDecoration(
                      color: selected ? AppColor.yellowColor : Colors.transparent,
                      border: Border.all(color: AppColor.yellowColor, width: 1.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      genres[i],
                      style: TextStyle(
                        color: selected ? AppColor.blackColor : AppColor.yellowColor,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          //movies list اللي هتظهر ف الاكسبلور
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              itemCount: movies.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.68,
              ),
              itemBuilder: (_, i) => MovieCard(
                movie: movies[i],
                onTap: onMovieTap,
              ),
            ),
          ),
        ],
      ),
    );
  }
}