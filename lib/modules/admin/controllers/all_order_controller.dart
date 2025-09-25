import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/constants.dart';
import '../../orders/models/order_model.dart';
import '../../orders/service/order_service.dart';

class AllOrdersController extends GetxController {
  final orders = <OrderModel>[].obs;
  final RxString selectedStatus = 'Pending'.obs;
  final isLoading = true.obs;
  final isDeleting = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    isLoading.value = true;
    try {
      final fetchedOrders = await OrderService.getOrders(
        status: selectedStatus.value,
      );
      orders.assignAll(fetchedOrders);
    } catch (e) {
      _showErrorSnackbar('Failed to fetch orders', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      final success = await OrderService.updateOrder(orderId, newStatus);
      if (success) {
        _showSuccessSnackbar('Order status updated to $newStatus');
        await fetchOrders();
      } else {
        _showErrorSnackbar('Failed to update order status', 'Unknown error');
      }
    } catch (e) {
      _showErrorSnackbar('Failed to update order status', e.toString());
    }
  }

  Future<void> deleteOrder(String orderId) async {
    isDeleting.value = true;
    try {
      final success = await OrderService.deleteOrder(orderId);
      if (success) {
        _showSuccessSnackbar('Order deleted successfully');
        await fetchOrders();
      } else {
        _showErrorSnackbar('Failed to delete order', 'Unknown error');
      }
    } catch (e) {
      _showErrorSnackbar('Failed to delete order', e.toString());
    } finally {
      isDeleting.value = false;
    }
  }

  void changeStatusFilter(String? status) {
    if (status != null) {
      selectedStatus.value = status;
      fetchOrders();
    }
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      backgroundColor: AppColors.primaryColor,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 300),
    );
  }

  void _showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 300),
    );
  }
}
