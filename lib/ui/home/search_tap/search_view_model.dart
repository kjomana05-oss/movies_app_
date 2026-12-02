import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/cubit/search_cubit.dart';
import '../../../core/utils/context_extentions.dart';
import '../../../core/utils/recources/app_assets.dart';
import '../../../core/utils/recources/app_colors.dart';
import '../../../models/movies_model.dart';
import '../movie_card.dart';

class SearchTab extends StatelessWidget {
  final SearchStatus status;
  final List<Movie> movies;
  final String? error;
  final ValueChanged<String> onQueryChanged;
  final void Function(Movie)? onMovieTap;
  final VoidCallback? onRetry;

  const SearchTab({
    super.key,
    required this.status,
    required this.movies,
    required this.onQueryChanged,
    this.error,
    this.onMovieTap,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return
      SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.width * 0.04,
                context.height * 0.02,
                context.width * 0.04,
                0,
              ),
              //SEARCH TEXT INPUT
              child: TextField(
                onChanged: onQueryChanged,
                textInputAction: TextInputAction.search,//TO MAKE THE SEARCH ICON APPEAR ON THE KEYBOARD
                cursorColor: AppColor.yellowColor,
                style: TextStyle(color: AppColor.whiteColor, fontSize: context.width * 0.042),
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: TextStyle(
                    color: AppColor.whiteColor.withAlpha(150),
                    fontSize: context.width * 0.042,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(context.width * 0.035),
                    child: SizedBox(
                      width: context.width * 0.055,
                      height: context.width * 0.055,
                      child: SvgPicture.asset(
                        'assets/svg/search_un.svg',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  filled: true,
                  fillColor: AppColor.darkGrayColor,
                  contentPadding:
                  EdgeInsets.symmetric(vertical: context.height * 0.02),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(height: context.height * 0.02),
            Expanded(child: _body(context)),
          ],
        ),
    );
  }
//read search state
  Widget _body(BuildContext context) {
    //no user search =>view the emptySearch png
    if (status == SearchStatus.initial) {
      return _InitialSearch(context: context);
    }
    //loading
    if (status == SearchStatus.loading && movies.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: AppColor.yellowColor),
      );
    }
    //no loading
    if (status == SearchStatus.error && movies.isEmpty) {
      return _ErrorState(
        message: error ?? 'Something went wrong',
        onRetry: onRetry,
      );
    }
    //if their is no movie match the search
    if (movies.isEmpty) {
      return const _Message('No movies found');
    }
//movies after search showed like this list
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        context.width * 0.04,
        0,
        context.width * 0.04,
        context.height * 0.15,
      ),
      itemCount: movies.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: context.width * 0.5,
        crossAxisSpacing: context.width * 0.03,
        mainAxisSpacing: context.width * 0.03,
        childAspectRatio: 0.68,
      ),
      itemBuilder: (_, i) => MovieCard(
        movie: movies[i],
        onTap: onMovieTap,
      ),
    );
  }
}
//no search
class _InitialSearch extends StatelessWidget {
  final BuildContext context;

  const _InitialSearch({required this.context});

  @override
  Widget build(BuildContext _) {
    final double imageSize = context.width * 0.35;

    return Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: context.height * 0.08),
           child: Image.asset(
           AppAssets.emptySearch,
           width: imageSize,
          height: imageSize,
          fit: BoxFit.contain,
         ),
      ),
    );
  }
}
//message
class _Message extends StatelessWidget {
  final String text;
  const _Message(this.text);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: AppColor.whiteColor),
      ),
    );
  }
}
//loading error
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const _ErrorState({
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
         children: [
           Text(
             message,
             textAlign: TextAlign.center,
             style: TextStyle(color: AppColor.whiteColor),
           ),
           if (onRetry != null)
             ElevatedButton(
               onPressed: onRetry,
               child: const Text('Retry'),
             ),
         ]
        ),
      ),
    );
  }
}
