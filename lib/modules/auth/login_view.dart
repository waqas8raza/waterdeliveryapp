import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/forget_password_view.dart';
import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
import 'package:waterdeliveryapp/modules/auth/user_register_view.dart';
import 'package:waterdeliveryapp/modules/bottom_nav_bar/bottom_nav_bar_view.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/utils/app_toast.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/utils/input_validator.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/elevated_container_widget.dart';
import 'package:waterdeliveryapp/widgets/text_fields/app_text_field.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  final loader = Get.find<LoadingController>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (formKey.currentState!.validate()) {
      try {
        loader.show();
        await AuthService.loginUser(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
        loader.hide();
      } catch (e) {
        loader.hide();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryColor.withOpacity(0.9),
              AppColors.backgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Form(
            key: formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: SingleChildScrollView(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 50.h),
                      Hero(
                        tag: 'app_logo',
                        child: Image.asset(
                          AppImages.appLogo,
                          height: 100.h,
                          width: 100.w,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      appContainer(
                        child: Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Column(
                            children: [
                              Text(
                                "Welcome Back",
                                style: TextStyle(
                                  fontFamily: AppFamily.poppinsSemiBold,
                                  fontSize: 24.sp,
                                  color: AppColors.textColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "Sign in to continue",
                                style: TextStyle(
                                  fontFamily: AppFamily.poppinsRegular,
                                  fontSize: 14.sp,
                                  color: AppColors.textColor.withOpacity(0.6),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              AppTextField.email(
                                heading: "Email",
                                controller: emailController,
                                hintText: "Enter your email",
                                validator: (value) =>
                                    AppValidator.validateEmail(value!),
                              ),
                              SizedBox(height: 16.h),
                              AppTextField.password(
                                heading: "Password",
                                controller: passwordController,
                                validator: (value) =>
                                    AppValidator.validatePassword(value!),
                                hintText: "Enter your password",
                              ),
                              // SizedBox(height: 8.h),
                              // Align(
                              //   alignment: Alignment.centerRight,
                              //   child: TextButton(
                              //     onPressed: () {
                              //       Get.to(() => const ForgetView());
                              //     },
                              //     child: Text(
                              //       "Forgot Password?",
                              //       style: TextStyle(
                              //         fontSize: 14.sp,
                              //         fontWeight: FontWeight.w500,
                              //         color: AppColors.buttonColor,
                              //         fontFamily: AppFamily.poppinsRegular,
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              SizedBox(height: 15.h),
                              Obx(() {
                                return PrimaryButton(
                                  size: Size(double.infinity, 48.h),
                                  text: loader.isLoading.value
                                      ? 'Signing In...'
                                      : "Sign In",
                                  onPressed: loader.isLoading.value
                                      ? null
                                      : _handleLogin,
                                );
                              }),
                              SizedBox(height: 10.h),

                              TextButton.icon(
                                onPressed: () async {
                                  final user =
                                      await AuthService.signInWithGoogle();
                                  if (user == null) {
                                    showToast("Something went wrong");
                                  } else {
                                    AuthService.getUserData(
                                      FirebaseAuth.instance.currentUser!.uid,
                                    );
                                    Get.offAll(() => BottomNavBarView());
                                  }
                                },
                                label: Text("Google Login"),
                                icon: Icon(Icons.g_mobiledata),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        color: Colors.transparent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account?",
              style: TextStyle(
                fontFamily: AppFamily.poppinsRegular,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textColor,
              ),
            ),
            TextButton(
              onPressed: () {
                Get.to(() => const UserRegisterView());
              },
              child: Text(
                "Sign Up",
                style: TextStyle(
                  fontFamily: AppFamily.poppinsSemiBold,
                  fontSize: 14.sp,
                  color: AppColors.buttonColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
