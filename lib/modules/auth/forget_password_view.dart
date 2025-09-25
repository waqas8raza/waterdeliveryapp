import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/app_images.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/auth/controllers/forget_password_controller.dart';
import 'package:waterdeliveryapp/modules/profile/profile_view.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/app_app_bar.dart';
import 'package:waterdeliveryapp/widgets/elevated_container_widget.dart';

import '../../widgets/buttons/primary_button.dart';
import '../../widgets/text_fields/app_text_field.dart';

class ForgetView extends StatefulWidget {
  const ForgetView({super.key});

  @override
  State<ForgetView> createState() => _ForgetViewState();
}

class _ForgetViewState extends State<ForgetView> {
  final ForgetPasswordController controller = Get.put(
    ForgetPasswordController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppAppBar(title: ""),
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              child: appContainer(
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    children: [
                      Image.asset(
                        AppImages.appLogo,
                        height: 200.h,
                        width: 200.w,
                      ),
                      const Text(
                        "Forgot Password?",
                        style: TextStyle(
                          fontFamily: AppFamily.barlowSemiBold,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        textAlign: TextAlign.center,
                        "If you forget your password, don't worry just reset it.",
                        style: TextStyle(
                          fontFamily: AppFamily.poppinsRegular,
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      SizedBox(height: 10),
                      AppTextField.email(
                        heading: "Email",
                        hintText: "Email",
                        controller: controller.emailController,
                      ),
                      SizedBox(height: 30),
                      PrimaryButton(
                        size: const Size(double.infinity, 35),
                        text: "Send Reset Link ",
                        onPressed: () {
                          Get.to(() => const ProfileView());
                        },
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
