import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/login_view.dart';
import 'package:waterdeliveryapp/modules/bottom_nav_bar/bottom_nav_bar_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize fade animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();

    // Navigate to LoginView after 3 seconds
    Timer(const Duration(seconds: 3), () {
      FirebaseAuth.instance.authStateChanges().listen((User? user) {
        if (user != null) {
          // User is signed in → Go to Home
          Get.offAll(() => BottomNavBarView());
        } else {
          // User is signed out → Go to Login
          Get.offAll(() => const LoginView());
        }
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryColor,
              Color(0xFF1E88E5), // A complementary blue shade
            ],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                 Hero(
                  tag: 'app_logo',
                  child: Image.asset(
                    AppImages.appLogo,
                    height: 100.h,
                    width: 100.w,
                  ),
                ),

                Image.asset(
                  "assets/sp.gif",
                  // color: Colors.white.withAlpha(1000),
                ),

                // Text(
                //   'Water Delivery',
                //   style: TextStyle(
                //     fontSize: 24.sp,
                //     fontWeight: FontWeight.bold,
                //     color: Colors.white,
                //     letterSpacing: 1.5,
                //   ),
                // ),
                SizedBox(height: 40.h),
                const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
