import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/headings/app_heading.dart';
import 'package:waterdeliveryapp/widgets/profile_app_bar.dart';

class ContactUsController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();
  final isSubmitting = false.obs;

  void submitForm() {
    if (formKey.currentState!.validate()) {
      isSubmitting.value = true;
      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        Get.snackbar(
          'Success',
          'Thank you for your message! We will get back to you soon.',
          backgroundColor: AppColors.primaryColor,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );
        nameController.clear();
        emailController.clear();
        messageController.clear();
        isSubmitting.value = false;
      });
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.onClose();
  }
}

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ContactUsController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 600;
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 20.0,
              ),
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildContactForm(controller)),
                        const SizedBox(width: 16),
                        Expanded(child: _buildContactDetails()),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const AppHeading(text: "Contact Us"),
                        const SizedBox(height: 10),
                        Text(
                          "Have questions or need support? Reach out to us using the form below or our contact details.",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: AppFamily.poppinsRegular,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildContactForm(controller),
                        const SizedBox(height: 20),
                        _buildContactDetails(),
                      ],
                    ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildContactForm(ContactUsController controller) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Send Us a Message",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: AppFamily.poppinsSemiBold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: controller.nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(fontFamily: AppFamily.poppinsRegular),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                ),
                style: TextStyle(fontFamily: AppFamily.poppinsRegular),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(fontFamily: AppFamily.poppinsRegular),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                ),
                style: TextStyle(fontFamily: AppFamily.poppinsRegular),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  ).hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controller.messageController,
                decoration: InputDecoration(
                  labelText: "Message",
                  labelStyle: TextStyle(fontFamily: AppFamily.poppinsRegular),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: AppColors.primaryColor),
                  ),
                ),
                style: TextStyle(fontFamily: AppFamily.poppinsRegular),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your message';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Obx(
                () => PrimaryButton(
                  size: const Size(double.infinity, 40),
                  text: controller.isSubmitting.value
                      ? "Submitting..."
                      : "Send Message",
                  onPressed: controller.isSubmitting.value
                      ? null
                      : controller.submitForm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactDetails() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Contact Details",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: AppFamily.poppinsSemiBold,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Email: delivosupply@gmail.com",
              style: TextStyle(
                fontSize: 14,
                fontFamily: AppFamily.poppinsRegular,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Phone: +1-800-555-1234",
              style: TextStyle(
                fontSize: 14,
                fontFamily: AppFamily.poppinsRegular,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Address: 123 Water St, City, Pakistan",
              style: TextStyle(
                fontSize: 14,
                fontFamily: AppFamily.poppinsRegular,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "We're here to assist you with your water delivery needs. Reach out anytime!",
              style: TextStyle(
                fontSize: 14,
                fontFamily: AppFamily.poppinsRegular,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
