import 'package:flutter/material.dart';
import '../../core/utils/context_extentions.dart';
import '../../models/movies_model.dart';
import 'movie_card.dart';

class FocusedMovie extends StatelessWidget {
  final List<Movie> movies;
  final PageController controller;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;
  final void Function(Movie)? onTap;

  const FocusedMovie({
    super.key,
    required this.movies,
    required this.controller,
    required this.currentIndex,
    required this.onPageChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final count = movies.isEmpty ? 3 : movies.length;

    return SizedBox(
      height: context.height *0.42,
      child: PageView.builder(
        controller: controller,
        itemCount: count,
        onPageChanged: onPageChanged,
        itemBuilder: (context, i) {
          return AnimatedScale(
            scale: i == currentIndex ? 1.0 : 0.8,
            duration: const Duration(milliseconds: 250),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: MovieCard(
                movie: movies.isEmpty ? null : movies[i],
                onTap: onTap,
              ),
            ),
          );
        },
      ),
    );
  }
}