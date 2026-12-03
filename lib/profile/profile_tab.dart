import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../models/movies_model.dart';
import '../core/utils/resources/app_assets.dart';
import '../core/utils/resources/app_colors.dart';
import '../core/utils/resources/app_routes.dart';
import '../ui/home/Home_screen/movie_details_home.dart';
import 'profile_cubit.dart';
import 'profile_state.dart';
import 'update_profile_screen.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  static const List<String> avatars = [
    AppAssets.avatar1,
    AppAssets.avatar2,
    AppAssets.avatar3,
    AppAssets.avatar4,
    AppAssets.avatar5,
    AppAssets.avatar6,
    AppAssets.avatar7,
    AppAssets.avatar8,
    AppAssets.avatar9,
  ];

  Future<void> _exitToLogin(BuildContext context) async {
    try {
      await GoogleSignIn().signOut();
    } catch (_) {}

    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;
    context.read<ProfileCubit>().clearProfile();

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.loginRouteName,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final safeIndex =
        (state.avatarIndex >= 0 && state.avatarIndex < avatars.length)
            ? state.avatarIndex
            : 0;
        String currentAvatar = avatars[safeIndex];

        List<Movie> moviesList = state.tabIndex == 0
            ? state.watchList
            : state.history;

        return Column(
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColor.darkGrayColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: width * 0.04,
                    right: width * 0.04,
                    top: height * 0.015,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: height * 0.16,
                            width: width * 0.348,
                            child: ClipOval(
                              child: Image.asset(
                                currentAvatar,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.04),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  '${state.watchList.length}',
                                  style: const TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: height * 0.005),
                                const Text(
                                  'Watch List',
                                  style: TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Text(
                                  '${state.history.length}',
                                  style: const TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: height * 0.005),
                                const Text(
                                  'History',
                                  style: TextStyle(
                                    color: AppColor.whiteColor,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.012),
                      Text(
                        state.isLoadingProfile && state.name.isEmpty
                            ? 'Loading...'
                            : state.name,
                        style: const TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: height * 0.015),
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: SizedBox(
                              height: height * 0.06,
                              child: ElevatedButton(
                                onPressed: () {
                                  ProfileCubit cubit = context
                                      .read<ProfileCubit>();
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          BlocProvider.value(
                                            value: cubit,
                                            child: const UpdateProfileScreen(),
                                          ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.yellowColor,
                                  foregroundColor: AppColor.blackColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Edit Profile',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.03),
                          Expanded(
                            flex: 2,
                            child: SizedBox(
                              height: height * 0.06,
                              child: ElevatedButton(
                                onPressed: () => _exitToLogin(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.redColor,
                                  foregroundColor: AppColor.whiteColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text('Exit'),
                                    SizedBox(width: 6),
                                    Icon(Icons.logout, size: 18),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.02),
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                context.read<ProfileCubit>().changeTab(0);
                              },
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.list,
                                    color: state.tabIndex == 0
                                        ? AppColor.yellowColor
                                        : AppColor.whiteColor,
                                  ),
                                  SizedBox(height: height * 0.005),
                                  Text(
                                    'Watch List',
                                    style: TextStyle(
                                      color: state.tabIndex == 0
                                          ? AppColor.yellowColor
                                          : AppColor.whiteColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.01),
                                  Container(
                                    height: 3,
                                    color: state.tabIndex == 0
                                        ? AppColor.yellowColor
                                        : Colors.transparent,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                context.read<ProfileCubit>().changeTab(1);
                              },
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.folder,
                                    color: state.tabIndex == 1
                                        ? AppColor.yellowColor
                                        : AppColor.whiteColor,
                                  ),
                                  SizedBox(height: height * 0.005),
                                  Text(
                                    'History',
                                    style: TextStyle(
                                      color: state.tabIndex == 1
                                          ? AppColor.yellowColor
                                          : AppColor.whiteColor,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.01),
                                  Container(
                                    height: 3,
                                    color: state.tabIndex == 1
                                        ? AppColor.yellowColor
                                        : Colors.transparent,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.015),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                child: moviesList.isEmpty
                    ? Center(
                  child: Image.asset(
                    AppAssets.emptySearch,
                    width: width * 0.35,
                    fit: BoxFit.contain,
                  ),
                )
                    : GridView.builder(
                  padding: EdgeInsets.only(bottom: height * 0.14),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.65,
                  ),
                  itemCount: moviesList.length,
                  itemBuilder: (context, index) {
                    Movie movie = moviesList[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BlocProvider.value(
                              value: context.read<ProfileCubit>(),
                              child: MovieDetailsHome(movieId: movie.id),
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          movie.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColor.darkGrayColor,
                              child: const Icon(
                                Icons.broken_image,
                                color: AppColor.whiteColor,
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}