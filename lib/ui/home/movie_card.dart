import 'package:flutter/material.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../models/movies_model.dart';

class MovieCard extends StatelessWidget {
  final Movie? movie;
  final void Function(Movie)? onTap;

  const MovieCard({super.key, this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    //الفيلم الواحد
    return GestureDetector(
      onTap: movie == null ? null : () => onTap?.call(movie!),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (movie == null)
              Container(color: AppColor.darkGrayColor)
            else
              Image.network(
                movie!.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: AppColor.darkGrayColor),
              ),
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColor.blackColor.withAlpha(150),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      movie?.rating.toString() ?? '0.0',
                      style: TextStyle(color: AppColor.whiteColor, fontSize: 12),
                    ),
                    const SizedBox(width: 3),
                    Icon(Icons.star, color: AppColor.yellowColor, size: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}