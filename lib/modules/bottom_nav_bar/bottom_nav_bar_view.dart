import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/bottom_nav_bar/nav_controller.dart';
import 'package:waterdeliveryapp/modules/home_view/home_view.dart';
import 'package:waterdeliveryapp/modules/orders/all_order_view.dart';
import 'package:waterdeliveryapp/modules/profile/profile_view.dart';

import '../admin/add_product_view.dart';

class BottomNavBarView extends StatelessWidget {
  BottomNavBarView({super.key});

  final BottomNavController _controller = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const HomeView(),
      const OrderView(),
      const ProfileView(),
      //  AddProductView
    ];

    return Scaffold(
      body: Obx(() => screens[_controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          backgroundColor: AppColors.primaryColor,
          selectedItemColor: AppColors.cardColor,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(
            fontFamily: "Poppins-SemiBold",
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontFamily: "Poppins-Regular",
            fontSize: 12,
          ),
          currentIndex: _controller.currentIndex.value,
          onTap: (index) => _controller.changeTab(index),
          items: [
            _buildBottomNavigationBarItem(
              "assets/home.svg",
              'Home',
              _controller.currentIndex.value == 0,
            ),
            _buildBottomNavigationBarItem(
              "assets/order.svg",
              'Orders',
              _controller.currentIndex.value == 1,
            ),
            _buildBottomNavigationBarItem(
              "assets/More.svg",
              'More',
              _controller.currentIndex.value == 2,
            ),
            // _buildBottomNavigationBarItem(
            //   "assets/More.svg",
            //   'More',
            //   _controller.currentIndex.value == 3,
            // ),
          ],
        ),
      ),
    );
  }

  /// Helper method to build a `BottomNavigationBarItem` with an image and label.
  BottomNavigationBarItem _buildBottomNavigationBarItem(
    String imagePath,
    String label,
    bool isSelected,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        imagePath,
        height: 24,
        width: 24,
        color: isSelected ? AppColors.cardColor : Colors.grey,
      ),
      label: label,
    );
  }
}
