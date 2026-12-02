import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/recources/app_assets.dart';
import '../../core/utils/recources/app_colors.dart';
import '../../models/movies_model.dart';
import 'profile_cubit.dart';
import 'profile_state.dart';
import 'update_profile_screen.dart';

// شاشة البروفايل الأساسية
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  // ليستة صور الأفاتار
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

  @override
  Widget build(BuildContext context) {
    // أبعاد الشاشة عشان المقاسات تبقى نسبة من الشاشة
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        // بنجيب صورة الأفاتار الحالية
        String currentAvatar = avatars[state.avatarIndex];

        // بنختار القايمة المعروضة حسب التاب (0 = Watch List ، 1 = History)
        List<Movie> moviesList = state.tabIndex == 0
            ? state.watchList
            : state.history;

        return Column(
          children: [
            // الجزء اللي فوق كله واخد خلفية جراي زي الديزاين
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
                      // الصف اللي فوق: الأفاتار والعدادات
                      Row(
                        children: [
                          // صورة الأفاتار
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

                          // عداد Watch List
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

                          // عداد History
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

                      // اسم المستخدم
                      Text(
                        state.name,
                        style: const TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: height * 0.015),

                      // زرار Edit Profile وزرار Exit
                      Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: SizedBox(
                              height: height * 0.06,
                              child: ElevatedButton(
                                onPressed: () {
                                  // بنجيب الكيوبيت الحالي ونبعته لشاشة التعديل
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
                                onPressed: () {
                                  // هنعمل الخروج هنا بعدين
                                },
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

                      // تابات Watch List و History
                      Row(
                        children: [
                          // تاب Watch List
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

                          // تاب History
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

            // الجزء اللي تحت على الخلفية السوداء: صورة الفشار أو الأفلام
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
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        movie.imageUrl ?? '',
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