import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/utils/resources/app_assets.dart';
import '../core/utils/resources/app_colors.dart';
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
  late int selectedAvatar;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final currentState = context.read<ProfileCubit>().state;
    nameController = TextEditingController(text: currentState.name);
    phoneController = TextEditingController(text: currentState.phone);
    selectedAvatar = (currentState.avatarIndex >= 0 &&
        currentState.avatarIndex < avatars.length)
        ? currentState.avatarIndex
        : 0;
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> _onUpdateData() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    try {
      await context.read<ProfileCubit>().saveProfileChanges(
        newName: nameController.text,
        newPhone: phoneController.text,
        newAvatarIndex: selectedAvatar,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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

                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () {

                    },
                    child: const Text(
                      'Reset Password',
                      style: TextStyle(color: AppColor.whiteColor),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.01),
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
                SizedBox(
                  width: double.infinity,
                  height: height * 0.06,
                  child: ElevatedButton(
                    onPressed: () {},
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

                SizedBox(
                  width: double.infinity,
                  height: height * 0.06,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _onUpdateData,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.yellowColor,
                      foregroundColor: AppColor.blackColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                        : const Text(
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