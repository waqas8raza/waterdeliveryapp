import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/orders/models/order_model.dart';
import 'package:waterdeliveryapp/modules/orders/models/product_model.dart';
import 'package:waterdeliveryapp/modules/orders/service/add_product_service.dart';
import 'package:waterdeliveryapp/utils/filter_image.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';

import '../../orders/controller/order_controller.dart';

class AppOrderWidget extends StatelessWidget {
  final String status;

  const AppOrderWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller with the provided status.
    final controller = Get.put(OrderController(status), tag: status);

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(color: AppColors.primaryColor),
        );
      }

      if (controller.errorMessage.value.isNotEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                controller.errorMessage.value,
                style: const TextStyle(
                  fontSize: 16,
                  fontFamily: AppFamily.poppinsRegular,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 10),
              PrimaryButton(
                size: const Size(150, 40),
                text: 'Retry',
                onPressed: controller.refreshOrders,
              ),
            ],
          ),
        );
      }

      if (controller.orders.isEmpty) {
        return const Center(
          child: Text(
            'No orders found',
            style: TextStyle(
              fontSize: 16,
              fontFamily: AppFamily.poppinsRegular,
            ),
          ),
        );
      }

      return RefreshIndicator(
        onRefresh: controller.refreshOrders,
        child: ListView.builder(
          shrinkWrap: true,
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: controller.orders.length,
          itemBuilder: (context, index) {
            final order = controller.orders[index];
            return _buildOrderCard(context, order);
          },
        ),
      );
    });
  }

  /// Builds a card widget for a single order.
  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Card(
        elevation: 2,
        color: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Order ID #',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFamily.poppinsSemiBold,
                          color: const Color(0xFF438373),
                        ),
                      ),
                      Text(
                        order.orderId,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          fontFamily: AppFamily.poppinsSemiBold,
                          color: const Color(0xFFD77216),
                        ),
                      ),
                    ],
                  ),
                  _buildStatusChip(order.status),
                ],
              ),
              const SizedBox(height: 5),
              // Show all products with details
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: order.products.map((orderProduct) {
                  return FutureBuilder<Product?>(
                    future: ProductService.getProductById(
                      orderProduct.productId,
                    ),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 4.0),
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        );
                      }
                      if (!snapshot.hasData || snapshot.hasError) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                            "Product ID: ${orderProduct.productId} | Qty: ${orderProduct.quantity} (Not found)",
                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: AppFamily.poppinsRegular,
                              color: Colors.red,
                            ),
                          ),
                        );
                      }
                      final product = snapshot.data!;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: getDriveImageUrl(product.image),
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    const CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error, color: Colors.red),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppFamily.poppinsSemiBold,
                                    ),
                                  ),
                                  Text(
                                    "Price: Rs. ${product.price.toStringAsFixed(2)}",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: AppFamily.poppinsRegular,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  Text(
                                    "Category: ${product.category}",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: AppFamily.poppinsRegular,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  Text(
                                    "Qty: ${orderProduct.quantity}",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: AppFamily.poppinsRegular,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }).toList(),
              ),

              Text(
                'Total: ${order.price}',
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: AppFamily.poppinsRegular,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds a status chip for the order.
  Widget _buildStatusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _getStatusColor(status),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          fontFamily: AppFamily.poppinsSemiBold,
          color: Colors.white,
        ),
      ),
    );
  }

  /// Returns a color based on the order status.
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'completed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
