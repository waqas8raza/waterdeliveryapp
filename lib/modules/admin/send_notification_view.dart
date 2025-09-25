import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../constants/constants.dart';
import '../../../utils/app_loader.dart';
import '../../../utils/font_family.dart';
import '../../../utils/input_validator.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/text_fields/app_text_field.dart';
import 'notifications/service/notification_web_serivice.dart';

class SendPromotionView extends StatelessWidget {
  SendPromotionView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _imageController = TextEditingController();
  final _clickActionController = TextEditingController();
  final LoadingController _loader = Get.find<LoadingController>();

  @override
  Widget build(BuildContext context) {
    final bool isDesktop = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Send Promotional Notification",
          style: TextStyle(
            fontFamily: AppFamily.poppinsRegular,
            color: AppColors.primaryColor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            color: Colors.white,
            width: isDesktop ? 600 : double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isDesktop ? 40 : 14.0,
              vertical: 20.0,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  AppTextField.basic(
                    controller: _titleController,
                    heading: "Notification Title",
                    hintText: "Enter promotion title",
                    validator: (value) => AppValidator.validateField(value),
                  ),
                  SizedBox(height: 20.h),
                  AppTextField.basic(
                    controller: _bodyController,
                    heading: "Notification Description",
                    hintText: "Enter promotion description",
                    maxLines: 3,
                    validator: (value) => AppValidator.validateField(value),
                  ),
                  SizedBox(height: 20.h),
                  AppTextField.basic(
                    controller: _imageController,
                    heading: "Image URL",
                    hintText:
                        "Enter image URL (e.g., https://example.com/image.jpg)",
                    keyboardType: TextInputType.url,
                    validator: (value) => AppValidator.validateField(value),
                  ),
                  SizedBox(height: 20.h),
                  AppTextField.basic(
                    controller: _clickActionController,
                    heading: "Click Action URL (Optional)",
                    hintText: "Enter URL to open on click (e.g., /promotions)",
                    keyboardType: TextInputType.url,
                    validator: (value) => null,
                  ),
                  SizedBox(height: 30.h),
                  PrimaryButton(
                    size: const Size(double.infinity, 40),
                    text: _loader.isLoading.value ? '' : "Send Promotion",
                    onPressed: () async {
                      await FCMService.sendPushNotification(
                        token:
                            "dujWPj0HSQyvlG0AHSeSYB:APA91bF_0WFvC7W9iSCx75ZJvpTMlD8QmN-GMu4mPs1MxUyZibYS-vhCiSVOHbJ4lNpt6vufgqXpvHNO8UuM9Thi6R8MkwsGN62baLEpdVtE7x5CrUXD56Y", // paste token from above
                        title: "Hello 👋",
                        body: "This is a test push notification",
                        imageUrl: "https://picsum.photos/200", // optional
                        clickAction: "/promotions", // optional
                      );
                    },
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
