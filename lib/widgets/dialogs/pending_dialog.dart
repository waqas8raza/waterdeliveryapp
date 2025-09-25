import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showAppDialog() {
  Get.dialog(
    Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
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
                        image: AssetImage(
                            "assets/images/mdi_account-pending-outline.png")))),
            const SizedBox(height: 16),
            // Heading
            const Text(
              'Registration Pending',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: "Poppins_Regular"),
            ),
            const SizedBox(height: 8),
            // Descriptive Text
            const Text(
              'Your Registration Process take '
              'some time, Please wait..... ',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  fontFamily: "Poppins_Regular"),
            ),
          ],
        ),
      ),
    ),
  );
}
