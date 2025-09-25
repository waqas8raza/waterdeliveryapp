import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/modules/bottom_nav_bar/bottom_nav_bar_view.dart';
import 'package:waterdeliveryapp/modules/home_view/home_view.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';

void showCompletedDialog({required String title, required String content}) {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Circular Image
            Container(
              height: 64,
              width: 64,
              decoration: BoxDecoration(
                color: const Color(0xff27665C),
                borderRadius: BorderRadius.circular(40),
                image: const DecorationImage(
                  scale: 1,
                  image: AssetImage(AppImages.appLogo),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Heading
            Text(
              textAlign: TextAlign.center,
              '$title ',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: "Poppins_Regular",
              ),
            ),
            const SizedBox(height: 8),
            // Descriptive Text
            Text(
              content,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w300,
                fontFamily: "Poppins_Regular",
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14.0),
              child: PrimaryButton(
                size: const Size(260, 34),
                text: "Proceede",
                onPressed: () {
                  Get.to(() =>  BottomNavBarView());
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
