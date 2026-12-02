import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app_c20/core/utils/context_extentions.dart';
import '../../api/movies_api.dart';
import '../../core/cubit/cubit_details.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../models/movies_model.dart';
import '../../models/movies_postman.dart';
import 'movie_card.dart';

class MovieDetailsHome extends StatefulWidget {
  final int movieId;

  const MovieDetailsHome({super.key, required this.movieId});

  @override
  State<MovieDetailsHome> createState() => _MovieDetailsHomeState();
}

class _MovieDetailsHomeState extends State<MovieDetailsHome> {
  late final DetailsCubit _detailsCubit;

  @override
  void initState() {
    super.initState();
    _detailsCubit = DetailsCubit(MoviesApi())..load(widget.movieId);
  }

  @override
  void dispose() {
    _detailsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.blackColor,
        body: BlocBuilder<DetailsCubit, DetailsState>(
          bloc: _detailsCubit,
          builder: (context, state) {
            if (state.status == DetailsStatus.loading && state.movie == null) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.status == DetailsStatus.error && state.movie == null) {
              return Center(
                child: Text(
                  state.error ?? 'error',
                  style: TextStyle(color: AppColor.whiteColor),
                ),
              );
            }
//similar
            MovieDetails? movie = state.movie;
            List<Movie> similar = state.similar;
//rating and likes
            String? posterUrl = movie?.largeCoverImage ?? movie?.mediumCoverImage;
            String heart = movie?.heart?.toString() ?? '0';
            String duration = movie?.duration?.toString() ?? '0';
            String star = movie?.rating?.toString() ?? '0.0';
//screen shot length=3
            List<String> screenshots = [];
            if (movie?.mediumScreenshotImage1 != null &&
                movie!.mediumScreenshotImage1!.isNotEmpty) {
              screenshots.add(movie.mediumScreenshotImage1!);
            }
            if (movie?.mediumScreenshotImage2 != null &&
                movie!.mediumScreenshotImage2!.isNotEmpty) {
              screenshots.add(movie.mediumScreenshotImage2!);
            }
            if (movie?.mediumScreenshotImage3 != null &&
                movie!.mediumScreenshotImage3!.isNotEmpty) {
              screenshots.add(movie.mediumScreenshotImage3!);
            }
//cast
            List<Cast> castList = movie?.cast ?? [];
            //genres related
            List<String> genresList = movie?.genres ?? [];

            return ListView(
              padding: EdgeInsets.only(bottom: context.height * 0.03),
              children: [
                SizedBox(
                  height: context.width * 1.3,
                  width: context.width,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Positioned.fill(
                        child: posterUrl != null && posterUrl.isNotEmpty
                            ? Image.network(
                          posterUrl,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                          errorBuilder: (_, __, ___) =>
                              Container(color: AppColor.darkGrayColor),
                        )
                            : Container(color: AppColor.darkGrayColor),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              stops: const [0.0, 0.65, 1.0],
                              colors: [
                                AppColor.blackColor.withAlpha(20),
                                AppColor.blackColor.withAlpha(80),
                                AppColor.blackColor,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        left: context.width * 0.04,
                        right: context.width * 0.04,
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: EdgeInsets.only(top: context.height * 0.01),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: Icon(
                                    Icons.arrow_back_ios,
                                    color: AppColor.whiteColor,
                                    size: context.width * 0.06,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: SvgPicture.asset(
                                    'assets/svg/save.svg',
                                    width: context.width * 0.065,
                                    height: context.width * 0.065,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Image.asset(
                        'assets/images/Group 21.png',
                        width: context.width * 0.18,
                        height: context.width * 0.18,
                        fit: BoxFit.contain,
                      ),

                      Positioned(
                        bottom: context.height * 0.025,
                        left: context.width * 0.04,
                        right: context.width * 0.04,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            //movie title
                            Text(
                              movie?.title ?? '',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColor.whiteColor,
                                fontSize: context.width * 0.052,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: context.height * 0.006),
                            //year
                            Text(
                              movie?.year?.toString() ?? '',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColor.whiteColor.withAlpha(180),
                                fontSize: context.width * 0.036,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.height * 0.015),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  child: SizedBox(
                    width: context.width,
                    height: context.height * 0.06,
                    //red watch
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: AppColor.whiteColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(context.width * 0.03),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        'Watch',
                        style: TextStyle(fontSize: context.width * 0.042),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: context.height * 0.015),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  //rating section
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: context.height * 0.012),
                          decoration: BoxDecoration(
                            color: AppColor.darkGrayColor,
                            borderRadius: BorderRadius.circular(context.width * 0.03),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/svg/heart.svg', width: context.width * 0.060),
                              SizedBox(width: context.width * 0.04),
                              Text(heart, style: TextStyle(color: AppColor.whiteColor, fontSize: context.width * 0.042)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: context.width * 0.02),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: context.height * 0.012),
                          decoration: BoxDecoration(
                            color: AppColor.darkGrayColor,
                            borderRadius: BorderRadius.circular(context.width * 0.03),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/svg/duration.svg', width: context.width * 0.060),
                              SizedBox(width: context.width * 0.04),
                              Text(duration, style: TextStyle(color: AppColor.whiteColor, fontSize: context.width * 0.042)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: context.width * 0.02),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: context.height * 0.012),
                          decoration: BoxDecoration(
                            color: AppColor.darkGrayColor,
                            borderRadius: BorderRadius.circular(context.width * 0.03),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/svg/star.svg', width: context.width * 0.060),
                              SizedBox(width: context.width * 0.04),
                              Text(star, style: TextStyle(color: AppColor.whiteColor, fontSize: context.width * 0.042)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.height * 0.02),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  //screen shots
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Screen Shots',
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: context.width * 0.046,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.012),
                      ...List.generate(screenshots.length, (index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: context.height * 0.015),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(context.width * 0.03),
                            child: Image.network(
                              screenshots[index],
                              height: context.height * 0.2,
                              width: context.width,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: context.height * 0.2,
                                width: context.width,
                                color: AppColor.darkGrayColor,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  //similar movies
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Similar',
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: context.width * 0.046,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.012),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: (similar.length / 2).ceil(),
                        separatorBuilder: (_, __) => SizedBox(height: context.height * 0.015),
                        itemBuilder: (context, index) {
                          int first = index * 2;
                          int second = first + 1;
                          return Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: context.height * 0.28,
                                  child: MovieCard(
                                    movie: similar[first],
                                    onTap: (m) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => MovieDetailsHome(movieId: m.id),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(width: context.width * 0.03),
                              Expanded(
                                child: second < similar.length
                                    ? SizedBox(
                                  height: context.height * 0.28,
                                  child: MovieCard(
                                    movie: similar[second],
                                    onTap: (m) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => MovieDetailsHome(movieId: m.id),
                                        ),
                                      );
                                    },
                                  ),
                                )
                                    : const SizedBox(),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.height * 0.02),
                //summary
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Summary',
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: context.width * 0.046,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.01),
                      Text(
                        (movie?.descriptionFull != null && movie!.descriptionFull!.isNotEmpty)
                            ? movie.descriptionFull!
                            : (movie?.descriptionIntro ?? ''),
                        style: TextStyle(
                          color: AppColor.whiteColor.withAlpha(220),
                          fontSize: context.width * 0.036,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.height * 0.02),
                //cast
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cast',
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: context.width * 0.046,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.012),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: castList.length,
                        separatorBuilder: (_, __) => SizedBox(height: context.height * 0.012),
                        itemBuilder: (context, index) {
                          Cast actor = castList[index];
                          final hasImage = actor.urlSmallImage != null &&
                              actor.urlSmallImage!.isNotEmpty;
                          return Container(
                            padding: EdgeInsets.all(context.width * 0.025),
                            decoration: BoxDecoration(
                              color: AppColor.darkGrayColor,
                              borderRadius: BorderRadius.circular(context.width * 0.03),
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(context.width * 0.025),
                                  child: Container(
                                    width: context.width * 0.15,
                                    height: context.height * 0.083,
                                    color: AppColor.blackColor,
                                    child: hasImage
                                        ? Image.network(
                                      actor.urlSmallImage!,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => Icon(
                                        Icons.person,
                                        color: AppColor.whiteColor,
                                        size: context.width * 0.06,
                                      ),
                                    )
                                        : Icon(
                                      Icons.person,
                                      color: AppColor.whiteColor,
                                      size: context.width * 0.06,
                                    ),
                                  ),
                                ),
                                SizedBox(width: context.width * 0.03),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Name : ${actor.name ?? ''}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: AppColor.whiteColor,
                                          fontSize: context.width * 0.034,
                                        ),
                                      ),
                                      SizedBox(height: context.height * 0.004),
                                      Text(
                                        'Character : ${actor.characterName ?? ''}',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: AppColor.whiteColor.withAlpha(190),
                                          fontSize: context.width * 0.032,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: context.height * 0.02),
                //genres
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.width * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Genres',
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: context.width * 0.046,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: context.height * 0.012),
                      Wrap(
                        spacing: context.width * 0.02,
                        runSpacing: context.height * 0.01,
                        children: List.generate(genresList.length, (index) {
                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.width * 0.035,
                              vertical: context.height * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.darkGrayColor,
                              borderRadius: BorderRadius.circular(context.width * 0.025),
                            ),
                            child: Text(
                              genresList[index],
                              style: TextStyle(
                                color: AppColor.whiteColor,
                                fontSize: context.width * 0.034,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}