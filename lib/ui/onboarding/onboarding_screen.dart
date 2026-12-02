import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/recources/app_assets.dart';
import 'package:movies_app_c20/core/utils/recources/app_routes.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_buttons.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_model.dart';
import 'package:movies_app_c20/ui/onboarding/text_style.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/utils/recources/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onNext() async {
    final isLastPage =
        _currentIndex == OnboardingModel.onboardingList.length - 1;

    if (isLastPage) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isOnboardingSeen', true);

      if (!mounted) return;
      // هنا التنقل للشاشة اللي بعد الـ Onboarding (مثلاً Login أو Home)
     Navigator.pushNamed(context,AppRoutes.homeRouteName);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onBack() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  String _getPrimaryButtonText(int index, int totalCount) {
    if (index == 0) return 'Explore Now';
    if (index == totalCount - 1) return 'Finish';
    return 'Next';
  }

  double _getBottomHeightRatio(int index, int totalCount) {
    if (index == 0) return 0.34; // شاشة البوستر الأولى
    if (index == 1) return 0.27; // أول شاشة بالكارت
    if (index == totalCount - 1) return 0.239; // آخر شاشة
    return 0.34; // الثلاث شاشات اللي في النص
  }

  @override
  Widget build(BuildContext context) {
    final items = OnboardingModel.onboardingList;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final item = items[index];
          final bool isFirstPage = index == 0;
          final bool isLastPage = index == items.length - 1;

          final titleStyle = isFirstPage
              ? AppTextStyles.onboardingTitle_1
              : AppTextStyles.onboardingTitle;

          final descriptionStyle = isFirstPage
              ? AppTextStyles.onboardingDescription_1
              : AppTextStyles.onboardingDescription;

          final bottomSectionHeight =
              screenHeight * _getBottomHeightRatio(index, items.length);

          return Stack(
            fit: StackFit.expand,
            children: [

              Container(color: AppColor.blackColor),


              Align(
                alignment: Alignment.topCenter,
                child: ClipRect(
                  child: Transform.scale(
                    scale: isLastPage ? 0.94 : 1.0,
                    alignment: Alignment.topCenter,
                    child: Image.asset(
                      item.image,
                      width: double.infinity,
                      height: isLastPage
                          ? screenHeight * 0.78
                          : screenHeight * 0.72,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            Icons.broken_image,
                            color: AppColor.whiteColor.withValues(alpha: 0.5),
                            size: 48,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              if (item.gradient != null)
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: item.gradient,
                      ),
                    ),
                  ),
                ),

              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: const [0.0, 0.52, 0.74, 1.0],
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          AppColor.blackColor.withValues(alpha: 0.85),
                          AppColor.blackColor,
                        ],
                      ),
                    ),
                  ),
                ),
              ),


              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  height: bottomSectionHeight,
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  decoration: BoxDecoration(
                    color: isFirstPage
                        ? Colors.transparent
                        : AppColor.blackColor,
                    borderRadius: isFirstPage
                        ? BorderRadius.zero
                        : const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Text(
                                item.title,
                                textAlign: TextAlign.center,
                                style: titleStyle,
                              ),
                              if (item.description != null) ...[
                                const SizedBox(height: 12),
                                Text(
                                  item.description!,
                                  textAlign: TextAlign.center,
                                  style: descriptionStyle,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      OnboardingButtons(
                        text: _getPrimaryButtonText(index, items.length),
                        showBack: _currentIndex > 0,
                        onPrimaryPressed: _onNext,
                        onBackPressed: _onBack,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}