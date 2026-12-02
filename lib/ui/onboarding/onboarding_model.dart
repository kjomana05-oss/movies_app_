import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/recources/app_assets.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String? description;
  final Gradient? gradient;

  const OnboardingModel({
    required this.image,
    required this.title,
    this.description,
    this.gradient,
  });

  static final List<OnboardingModel> onboardingList = [
    OnboardingModel(
      image: AppAssets.moviesPosters,
      title: "Find Your Next Favorite Movie Here",
      description:
          "Get access to a huge library of movies to suit all tastes. You will surely like it.",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 0.5, 0.91, 1.0],
        colors: [
          const Color(0xFF1E1E1E).withValues(alpha: 0.15),
          const Color(0xFF121312).withValues(alpha: 0.65),
          const Color(0xFF121312).withValues(alpha: 0.92),
          const Color(0xFF121312),
        ],
      ),
    ),
    OnboardingModel(
      image: AppAssets.onBoardingAvengers,
      title: "Discover Movies",
      description:
          "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 1.0],
        colors: [
          const Color(0xFF084250).withValues(alpha: 0.2),
          const Color(0xFF084250).withValues(alpha: 0.75),
        ],
      ),
    ),
    OnboardingModel(
      image: AppAssets.onBoardingOppenheimer,
      title: "Explore All Genres",
      description:
          "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 1.0],
        colors: [
          const Color(0xFF85210E).withValues(alpha: 0.2),
          const Color(0xFF85210E).withValues(alpha: 0.75),
        ],
      ),
    ),
    OnboardingModel(
      image: AppAssets.onBoardingBadBoys,
      title: "Create Watchlists",
      description:
          "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 1.0],
        colors: [
          const Color(0xFF4C2471).withValues(alpha: 0.2),
          const Color(0xFF4C2471).withValues(alpha: 0.75),
        ],
      ),
    ),
    OnboardingModel(
      image: AppAssets.onBoardingDrStrange,
      title: "Rate, Review, and Learn",
      description:
          "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 1.0],
        colors: [
          const Color(0xFF601321).withValues(alpha: 0.2),
          const Color(0xFF601321).withValues(alpha: 0.75),
        ],
      ),
    ),
    OnboardingModel(
      image: AppAssets.onBoarding1917,
      title: "Start Watching Now",
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 1.0],
        colors: [
          const Color(0xFF2A2C30).withValues(alpha: 0.2),
          const Color(0xFF2A2C30).withValues(alpha: 0.75),
        ],
      ),
    ),
  ];
}