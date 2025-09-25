import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/add_to_cart_controller.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';

import '../modules/cart/add_to_cart_view.dart';
import '../modules/profile/controller/profile_controller.dart';

class ProfileAppBar extends StatefulWidget implements PreferredSizeWidget {
  const ProfileAppBar({super.key});

  @override
  State<ProfileAppBar> createState() => _ProfileAppBarState();

  @override
  Size get preferredSize => Size.fromHeight(55.h);
}

class _ProfileAppBarState extends State<ProfileAppBar>
    with SingleTickerProviderStateMixin {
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final UserController userController = Get.find<UserController>();
    final AddToCartController cartController = Get.put(AddToCartController());

    return FadeTransition(
      opacity: _fadeAnimation,
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        leadingWidth: 60.w,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryColor.withOpacity(0.9),
                AppColors.primaryColor,
              ],
            ),
          ),
        ),
        leading: Padding(
          padding: EdgeInsets.all(8.w),
          child: Image.asset(
            AppImages.appLogo,
            fit: BoxFit.contain,
            height: 30.h,
            width: 55.w,
          ),
        ),
        actions: [
          Obx(
            () => Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, color: AppColors.white),
                  onPressed: () {
                    Get.to(() => const CartView());
                  },
                ),
                if (cartController.savedItems.isNotEmpty)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ),
                      child: Text(
                        "${cartController.savedItems.length}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: AppFamily.poppinsSemiBold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],

        title: Obx(() {
          final user = userController.user.value;
          final isLoading = userController.isLoading.value;

          if (isLoading) {
            return Text(
              'Loading...',
              style: TextStyle(
                fontFamily: AppFamily.poppinsRegular,
                color: AppColors.cardColor,
                fontSize: 14.sp,
              ),
            );
          } else if (user == null) {
            return Text(
              'User not found',
              style: TextStyle(
                fontFamily: AppFamily.poppinsRegular,
                color: AppColors.cardColor,
                fontSize: 14.sp,
              ),
            );
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.name.isNotEmpty ? user.name : 'No Name',
                  style: TextStyle(
                    fontFamily: AppFamily.poppinsSemiBold,
                    color: AppColors.cardColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  user.address.isNotEmpty ? user.address : 'No Address',
                  style: TextStyle(
                    color: AppColors.cardColor,
                    fontFamily: AppFamily.poppinsRegular,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            );
          }
        }),
      ),
    );
  }
}
