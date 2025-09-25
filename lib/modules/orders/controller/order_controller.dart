import 'package:get/get.dart';
import 'package:waterdeliveryapp/modules/orders/models/order_model.dart';
import 'package:waterdeliveryapp/modules/orders/service/order_service.dart';

/// Controller to manage orders using GetX for state management.
class OrderController extends GetxController {
  final OrderService _orderService = OrderService();
  final String status;

  /// Reactive list of orders.
  final RxList<OrderModel> orders = <OrderModel>[].obs;

  /// Reactive loading state.
  final RxBool isLoading = true.obs;

  /// Reactive error message.
  final RxString errorMessage = ''.obs;

  OrderController(this.status);

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  /// Fetches orders based on the provided status.
  /// Caches results to avoid redundant network calls.
  Future<void> fetchOrders({bool forceRefresh = false}) async {
    if (orders.isNotEmpty && !forceRefresh) {
      // Use cached data if available and not forced to refresh.
      isLoading.value = false;
      return;
    }

    try {
      isLoading.value = true;
      errorMessage.value = '';
      final fetchedOrders = await OrderService.getOrders(
        status: status,
        onlyCurrentUser: true,
      );
      orders.assignAll(fetchedOrders);
      if (orders.isEmpty) {
        errorMessage.value = 'No orders found';
      }
    } catch (e) {
      errorMessage.value = 'Failed to load orders: $e';
    } finally {
      isLoading.value = false;
    }
  }

  /// Refreshes the order list.
  Future<void> refreshOrders() => fetchOrders(forceRefresh: true);
}
