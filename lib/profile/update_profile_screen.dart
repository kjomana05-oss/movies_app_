import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/utils/recources/app_assets.dart';
import '../../core/utils/recources/app_colors.dart';
import 'profile_cubit.dart';
import 'profile_state.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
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

  // متحكمات النصوص للاسم ورقم الموبايل
  late TextEditingController nameController;
  late TextEditingController phoneController;

  // رقم الأفاتار المختار مؤقتاً جوه الشاشة
  late int selectedAvatar;

  @override
  void initState() {
    super.initState();
    // بنجيب البيانات الحالية من الكيوبيت أول ما الشاشة تفتح
    final currentState = context.read<ProfileCubit>().state;
    nameController = TextEditingController(text: currentState.name);
    phoneController = TextEditingController(text: currentState.phone);
    selectedAvatar = currentState.avatarIndex;
  }

  @override
  void dispose() {
    // بنقفل الكنترولرز لما نخرج من الشاشة
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // أبعاد الشاشة عشان المقاسات تبقى نسبة من الشاشة
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      appBar: AppBar(
        backgroundColor: AppColor.blackColor,
        foregroundColor: AppColor.yellowColor,
        title: const Text(
          'Pick Avatar',
          style: TextStyle(color: AppColor.yellowColor),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.04,
              vertical: height * 0.02,
            ),
            child: Column(
              children: [
                // صورة الأفاتار المختار حالياً
                SizedBox(
                  height: height * 0.16,
                  width: width * 0.348,
                  child: ClipOval(
                    child: Image.asset(
                      avatars[selectedAvatar],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.025),

                // خانة تعديل الاسم
                TextField(
                  controller: nameController,
                  style: const TextStyle(color: AppColor.whiteColor),
                  decoration: InputDecoration(
                    hintText: 'Name',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(
                      Icons.person,
                      color: AppColor.whiteColor,
                    ),
                    filled: true,
                    fillColor: AppColor.darkGrayColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.015),

                // خانة تعديل رقم الموبايل
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(color: AppColor.whiteColor),
                  decoration: InputDecoration(
                    hintText: 'Phone Number',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(
                      Icons.phone,
                      color: AppColor.whiteColor,
                    ),
                    filled: true,
                    fillColor: AppColor.darkGrayColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: height * 0.015),

                // خيار Reset Password
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {
                      // هنا نقدر نفتح شاشة تغيير الباسورد أو نعرض رسالة
                    },
                    child: const Text(
                      'Reset Password',
                      style: TextStyle(color: AppColor.whiteColor),
                    ),
                  ),
                ),

                SizedBox(height: height * 0.01),

                // شبكة اختيار الأفاتار (3 أعمدة)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: avatars.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedAvatar == index;

                    return GestureDetector(
                      onTap: () {
                        // بنغير الأفاتار المختار
                        setState(() {
                          selectedAvatar = index;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(width * 0.01),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColor.yellowColor.withOpacity(0.25)
                              : AppColor.darkGrayColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? AppColor.yellowColor
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(avatars[index], fit: BoxFit.cover),
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: height * 0.03),

                // زرار Delete Account
                SizedBox(
                  width: double.infinity,
                  height: height * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      // هنا نقدر نعمل حذف أو نرجع لورا
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.redColor,
                      foregroundColor: AppColor.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Delete Account'),
                  ),
                ),

                SizedBox(height: height * 0.012),

                // زرار Update Data لحفظ التعديلات
                SizedBox(
                  width: double.infinity,
                  height: height * 0.06,
                  child: ElevatedButton(
                    onPressed: () {
                      // بنحدث الأفاتار والاسم والرقم في الكيوبيت
                      context.read<ProfileCubit>().selectAvatar(selectedAvatar);
                      context.read<ProfileCubit>().updateProfile(
                        nameController.text,
                        phoneController.text,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.yellowColor,
                      foregroundColor: AppColor.blackColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Update Data',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
