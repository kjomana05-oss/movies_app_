import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/context_extentions.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../models/movies_model.dart';
import 'movie_card.dart';

class MoviesCategories extends StatelessWidget {
  final String title;
  final String seeMoreText;
  final List<Movie> movies;
  final VoidCallback onSeeMore;
  final void Function(Movie)? onTap;

  const MoviesCategories({
    super.key,
    required this.title,
    required this.seeMoreText,
    required this.movies,
    required this.onSeeMore,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final shown = movies.take(5).toList();
    final count = shown.isEmpty ? 3 : shown.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: TextStyle(color: AppColor.whiteColor, fontSize: 20)),
              GestureDetector(
                onTap: onSeeMore,
                child: Row(
                  children: [
                    Text(seeMoreText,
                        style: TextStyle(
                            color: AppColor.yellowColor, fontSize: 16)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward,
                        color: AppColor.yellowColor, size: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: context.height * 0.26,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: count,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => SizedBox(
              width: context.width * 0.35,
              child: MovieCard(
                movie: shown.isEmpty ? null : shown[i],
                onTap: onTap,
              ),
            ),
          ),
        ),
      ],
    );
  }
}