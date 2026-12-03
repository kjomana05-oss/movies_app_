import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/services/auth_error_mapper.dart';
import '../../core/services/auth_service.dart';
import '../../core/utils/resources/app_assets.dart';
import '../../core/utils/resources/app_colors.dart';
import '../../core/utils/resources/app_routes.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _authService = AuthService();

  final List<String> _avatars = [
    AppAssets.avatar1,
    AppAssets.avatar2,
    AppAssets.avatar3,
  ];
  int _selectedAvatar = 1;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    try {
      final credential = await _authService.registerWithEmail(
        email: _emailController.text,
        password: _passwordController.text,
      );

      final uid = credential.user?.uid;
      if (uid != null) {
        await _authService.saveUserData(
          uid: uid,
          name: _nameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          avatarIndex: _selectedAvatar,
        );
      }

      setState(() => _isLoading = false);
      Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
    } on FirebaseAuthException catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mapAuthError(e.code))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.02,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      icon: Icon(
                        Icons.arrow_back,
                        color: AppColor.yellowColor,
                        size: width * 0.06,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Register',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColor.yellowColor,
                          fontFamily: 'Roboto',
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.06),
                  ],
                ),
                SizedBox(height: height * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_avatars.length, (index) {
                    final isSelected = _selectedAvatar == index;
                    final radius = isSelected ? width * 0.14 : width * 0.095;

                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.025),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedAvatar = index),
                        child: CircleAvatar(
                          radius: radius,
                          backgroundColor: Colors.transparent,
                          backgroundImage: AssetImage(_avatars[index]),
                        ),
                      ),
                    );
                  }),
                ),
                SizedBox(height: height * 0.01),
                Text(
                  'Avatar',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.whiteColor,
                    fontFamily: 'Roboto',
                    fontSize: width * 0.035,
                  ),
                ),
                SizedBox(height: height * 0.02),
                CustomTextField(
                  hintText: 'Name',
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.nameIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  hintText: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: AppValidators.validateEmail,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.emailIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  hintText: 'Password',
                  controller: _passwordController,
                  isPassword: true,
                  validator: AppValidators.validatePassword,
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.passwordIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  hintText: 'Confirm Password',
                  controller: _confirmPasswordController,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password is required';
                    }
                    if (value != _passwordController.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.passwordIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                CustomTextField(
                  hintText: 'Phone Number',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Phone number is required';
                    }
                    return null;
                  },
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(width * 0.02),
                    child: SvgPicture.asset(
                      AppAssets.phoneIcon,
                      width: width * 0.05,
                      height: width * 0.05,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                CustomButton(
                  text: 'Create Account',
                  onPressed: _register,
                  isLoading: _isLoading,
                ),
                SizedBox(height: height * 0.015),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already Have Account ? ',
                      style: TextStyle(
                        color: AppColor.whiteColor,
                        fontFamily: 'Roboto',
                        fontSize: width * 0.033,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.loginRouteName,
                        );
                      },
                      child: Text(
                        'Login',
                        style: TextStyle(
                          color: AppColor.yellowColor,
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w500,
                          fontSize: width * 0.033,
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
    );
  }
}