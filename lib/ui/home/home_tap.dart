import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/context_extentions.dart';
import 'package:movies_app_c20/ui/home/focused_movie.dart';
import 'package:movies_app_c20/ui/home/movies_categories.dart';
import '../../core/utils/recources/app_assets.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../models/movies_model.dart';

class HomeTab extends StatefulWidget {
  final List<Movie> availableMovies;
  final String genreTitle;
  final String seeMoreText;
  final List<Movie> genreMovies;
  final void Function(Movie)? onMovieTap;
  final VoidCallback? onSeeMore;

  const HomeTab({
    super.key,
    this.availableMovies = const [],
    required this.genreTitle,
    this.seeMoreText = 'See More',
    this.genreMovies = const [],
    this.onMovieTap,
    this.onSeeMore,
  });

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  final PageController _controller = PageController(viewportFraction: 0.62);
  int _current = 0;
//image
  String? get _bgUrl => widget.availableMovies.isEmpty
      ? null
      : widget.availableMovies[_current].imageUrl;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (_bgUrl != null)
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  child: ImageFiltered(
                    key: ValueKey(_bgUrl),
                    imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                    child: Image.network(
                      _bgUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => ColoredBox(color:  AppColor.blackColor),
                    ),
                  ),
                ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColor.blackColor.withAlpha(120),
                      AppColor.blackColor.withAlpha(200),
                      AppColor.blackColor,
                    ],
                    stops: const [0.0, 0.5, 0.75],
                  ),
                ),
              ),
            ],
          ),
        ),

        SafeArea(
          bottom: false,
          child: ListView(
            padding: EdgeInsets.only(bottom: context.height * 0.15),
            children: [
              Image.asset(AppAssets.homeAvailableNow,
                  height: context.height * 0.11, fit: BoxFit.contain),
              SizedBox(height: context.height * 0.01),
              //available
              FocusedMovie(
                movies: widget.availableMovies,
                controller: _controller,
                currentIndex: _current,
                onPageChanged: (i) => setState(() => _current = i),
                onTap: widget.onMovieTap,
              ),
              //watch now =>see more
              SizedBox(height: context.height * 0.02),
              Image.asset(AppAssets.homeWatchNow,
                  height: context.height * 0.13, fit: BoxFit.contain),
              SizedBox(height: context.height * 0.03),
              MoviesCategories(
                title: widget.genreTitle,
                seeMoreText: widget.seeMoreText,
                movies: widget.genreMovies,
                onSeeMore: widget.onSeeMore ?? () {},
                onTap: widget.onMovieTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}