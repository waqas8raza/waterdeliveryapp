import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingController extends GetxController {
  final isLoading = false.obs;

  void show() => isLoading.value = true;
  void hide() => isLoading.value = false;
}

class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isLoading = Get.find<LoadingController>().isLoading.value;
      return isLoading
          ? Container(
              color: Colors.black.withOpacity(0.4),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            )
          : const SizedBox.shrink();
    });
  }
}
