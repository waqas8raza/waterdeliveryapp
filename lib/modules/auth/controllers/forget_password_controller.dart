import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordController extends GetxController {
  final TextEditingController emailController = TextEditingController();

  final isLoading = false.obs;

  //// Foret password logic////

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
