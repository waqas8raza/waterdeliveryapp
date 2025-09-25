import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/models/user_register_model.dart';
import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/utils/input_validator.dart';
import 'package:waterdeliveryapp/widgets/app_app_bar.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/text_fields/app_text_field.dart';

class UserRegisterView extends StatefulWidget {
  const UserRegisterView({super.key});

  @override
  State<UserRegisterView> createState() => _UserRegisterViewState();
}

class _UserRegisterViewState extends State<UserRegisterView>
    with SingleTickerProviderStateMixin {
  final loader = Get.find<LoadingController>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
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
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (formKey.currentState!.validate()) {
      try {
        loader.show();
        await AuthService.registerUser(
          user: AppUser(
            userId: '',
            name: nameController.text.trim(),
            email: emailController.text.trim(),
            phone: phoneController.text.trim(),
            address: addressController.text.trim(),
          ),
          password: passwordController.text.trim(),
        );
        loader.hide();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Registration successful'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        );
        Get.back(); // Navigate back to login screen after successful registration
      } catch (e) {
        loader.hide();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration failed: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.all(16.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
        );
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
          child: SingleChildScrollView(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  //  SizedBox(height: 40.h),
                  Hero(
                    tag: 'app_logo',
                    child: Image.asset(
                      AppImages.appLogo,
                      height: 180.h,
                      width: 180.w,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Material(
                      elevation: 8,
                      borderRadius: BorderRadius.circular(16.r),
                      child: Container(
                        padding: EdgeInsets.all(20.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Form(
                          key: formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Create Account",
                                style: TextStyle(
                                  fontFamily: AppFamily.poppinsSemiBold,
                                  fontSize: 24.sp,
                                  color: AppColors.textColor,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "Join us to get started",
                                style: TextStyle(
                                  fontFamily: AppFamily.poppinsRegular,
                                  fontSize: 14.sp,
                                  color: AppColors.textColor.withOpacity(0.6),
                                ),
                              ),
                              SizedBox(height: 24.h),
                              AppTextField.basic(
                                heading: "Name",
                                hintText: "Enter your name",
                                controller: nameController,
                                validator: (value) =>
                                    AppValidator.validateName(value!),
                              ),
                              SizedBox(height: 16.h),
                              AppTextField.email(
                                heading: "Email",
                                hintText: "Enter your email",
                                controller: emailController,
                                validator: (value) =>
                                    AppValidator.validateEmail(value!),
                              ),
                              SizedBox(height: 16.h),
                              AppTextField.password(
                                heading: "Password",
                                hintText: "Enter your password",
                                controller: passwordController,
                                validator: (value) =>
                                    AppValidator.validatePassword(value!),
                              ),
                              SizedBox(height: 16.h),
                              AppTextField.basic(
                                heading: "Phone",
                                hintText: "Enter your phone number",
                                controller: phoneController,
                                keyboardType: TextInputType.phone,
                                validator: (value) =>
                                    AppValidator.validatePhoneNumber(value!),
                              ),
                              SizedBox(height: 16.h),
                              AppTextField.basic(
                                heading: "Address",
                                hintText: "Enter your address",
                                controller: addressController,
                                validator: (value) =>
                                    AppValidator.validateName(value!),
                                maxLines: 3,
                              ),
                              SizedBox(height: 24.h),
                              Obx(() {
                                return PrimaryButton(
                                  size: Size(double.infinity, 48.h),
                                  text: loader.isLoading.value
                                      ? 'Registering...'
                                      : "Sign Up",
                                  onPressed: loader.isLoading.value
                                      ? null
                                      : _handleRegister,
                                );
                              }),
                              //  SizedBox(height: 24.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                ],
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
              "Already have an account?",
              style: TextStyle(
                fontFamily: AppFamily.poppinsRegular,
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textColor,
              ),
            ),
            TextButton(
              onPressed: () {
                Get.back();
              },
              child: Text(
                "Sign In",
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
