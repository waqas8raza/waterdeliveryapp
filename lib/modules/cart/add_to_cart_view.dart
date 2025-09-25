import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/modules/address/add_address_view.dart';
import 'package:waterdeliveryapp/modules/profile/profile_view.dart';
import 'package:waterdeliveryapp/utils/filter_image.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';
import 'package:waterdeliveryapp/widgets/buttons/primary_button.dart';
import 'package:waterdeliveryapp/widgets/headings/app_heading.dart';
import 'package:waterdeliveryapp/widgets/profile_app_bar.dart';
import 'package:waterdeliveryapp/utils/add_to_cart_controller.dart';
import 'package:waterdeliveryapp/utils/app_loader.dart';
import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
import 'package:waterdeliveryapp/modules/orders/models/order_model.dart';
import 'package:waterdeliveryapp/modules/orders/service/order_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../address/controller/address_controller.dart';
import '../admin/notifications/service/notification_cervice.dart';
import '../profile/controller/profile_controller.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    final AddToCartController cartController = Get.find<AddToCartController>();
    final UserController userController = Get.find<UserController>();
    final loader = Get.find<LoadingController>();
    final AddressController addressController = Get.put(AddressController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const ProfileAppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
        child: GetBuilder<AddToCartController>(
          builder: (controller) => Obx(
            () => controller.savedItemList.isEmpty
                ? const Center(
                    child: Text(
                      "Your cart is empty",
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: AppFamily.poppinsRegular,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: ListView(
                          children: [
                            // CART ITEMS
                            ...controller.savedItemList.map(
                              (item) =>
                                  _buildCartItem(context, controller, item),
                            ),

                            const SizedBox(height: 10),

                            // CART SUMMARY
                            _buildCartSummary(controller),

                            const SizedBox(height: 20),

                            // 📍 ADDRESS SELECTION
                            const AppHeading(text: "Select Delivery Address"),
                            const SizedBox(height: 10),
                            Obx(() {
                              if (addressController.addresses.isEmpty) {
                                return const Text(
                                  "No saved addresses. Please add one.",
                                );
                              }
                              return Column(
                                children: addressController.addresses
                                    .map(
                                      (addr) => RadioListTile<String>(
                                        title: Text(addr.address),
                                        value: addr.address,
                                        groupValue: addressController
                                            .selectedAddress
                                            .value,
                                        onChanged: (value) {
                                          if (value != null) {
                                            addressController.selectAddress(
                                              value,
                                            );
                                          }
                                        },
                                      ),
                                    )
                                    .toList(),
                              );
                            }),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),
                      PrimaryButton(
                        size: Size(double.infinity, 40),
                        text: "Add/Update Address",
                        onPressed: () {
                          Get.to(() => AddAddressView());
                        },
                      ),
                      10.verticalSpace,
                      // ElevatedButton(
                      //   onPressed: () {
                      //     // 🔔 Show local notification on button press
                      //     NotificationService.showNotification(
                      //       title: "Hello 👋",
                      //       body: "This is a manual local notification",
                      //     );
                      //   },
                      //   child: const Text("Send Local Notification"),
                      // ),
                      // PLACE ORDER BUTTON
                      userController.user.value?.address == "" ||
                              userController.user.value?.phone == ""
                          ? PrimaryButton(
                              size: Size(double.infinity, 40),
                              text: "Complete Profile",
                              onPressed: () {
                                Get.to(() => ProfileView());
                              },
                            )
                          : PrimaryButton(
                              size: const Size(double.infinity, 40),
                              text: loader.isLoading.value ? '' : "Place Order",
                              onPressed: loader.isLoading.value
                                  ? null
                                  : () async {
                                      if (controller.savedItemList.isNotEmpty) {
                                        loader.show();
                                        try {
                                          final selectedAddress =
                                              addressController
                                                  .selectedAddress
                                                  .value;
                                          if (selectedAddress.isEmpty) {
                                            Get.snackbar(
                                              'Error',
                                              'Please select a delivery address',
                                            );
                                            loader.hide();
                                            return;
                                          }

                                          // Generate unique order ID
                                          String generateOrderId() {
                                            final random = DateTime.now()
                                                .millisecondsSinceEpoch
                                                .remainder(1000000);
                                            return random.toString().padLeft(
                                              6,
                                              '0',
                                            );
                                          }

                                          final currentUser =
                                              AuthService.getCurrentUser();
                                          if (currentUser == null) {
                                            Get.snackbar(
                                              'Error',
                                              'User not logged in',
                                            );
                                            return;
                                          }

                                          final userData =
                                              await AuthService.getUserData(
                                                currentUser.uid,
                                              );
                                          if (userData == null) {
                                            Get.snackbar(
                                              'Error',
                                              'User data not found',
                                            );
                                            return;
                                          }
                                          if (userData.status == "block") {
                                            Get.snackbar(
                                              'Complain',
                                              'You are blocked  😒',
                                            );
                                            return;
                                          }

                                          final deviceToken =
                                              await FirebaseMessaging.instance
                                                  .getToken();

                                          final productList = controller
                                              .savedItemList
                                              .map(
                                                (item) => OrderProduct(
                                                  productId: item['id']
                                                      .toString(),
                                                  quantity: item['qty'] as int,
                                                ),
                                              )
                                              .toList();

                                          final totalPrice = controller
                                              .savedItemList
                                              .fold<double>(
                                                0.0,
                                                (sum, item) =>
                                                    sum +
                                                    (item['price'] as double) *
                                                        (item['qty'] as int),
                                              );

                                          final order = OrderModel(
                                            orderId: generateOrderId(),
                                            userId: currentUser.uid,
                                            status: 'Pending',
                                            price: totalPrice,
                                            deviceToken: deviceToken ?? '',
                                            user: userData,
                                            products: productList,
                                            address: selectedAddress.isEmpty
                                                ? userData.address
                                                : selectedAddress,
                                          );

                                          await OrderService.createOrder(order);

                                          controller.clearAllSavedItems();
                                        } catch (e) {
                                          Get.snackbar(
                                            'Error',
                                            'Failed to place order: $e',
                                          );
                                        } finally {
                                          loader.hide();
                                        }
                                      }
                                    },
                            ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartItem(
    BuildContext context,
    AddToCartController controller,
    Map<String, dynamic> item,
  ) {
    log(">>${item['isGift']}");
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: getDriveImageUrl(item['image']),
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              placeholder: (context, url) => const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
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
                  item['name'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: AppFamily.poppinsSemiBold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  item['description'],
                  style: const TextStyle(
                    fontSize: 10,

                    fontFamily: AppFamily.poppinsSemiBold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "Rs. ${item['price']}",
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.primaryColor,
                    fontFamily: AppFamily.poppinsRegular,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.remove_circle,
                        color: AppColors.primaryColor,
                      ),
                      onPressed: () {
                        if (item['qty'] > 1) {
                          controller.updateQuantity(
                            item['id'],
                            item['qty'] - 1,
                          );
                        }
                      },
                    ),
                    Text(
                      "${item['qty']}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontFamily: AppFamily.poppinsRegular,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.add_circle,
                        color: AppColors.primaryColor,
                      ),
                      onPressed: item['isGift']
                          ? null
                          : () {
                              controller.updateQuantity(
                                item['id'],
                                item['qty'] + 1,
                              );
                            },
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () {
              //   controller.clearAllSavedItems();
              controller.toggleItem(
                item['id'],
                item['id'],
                item['name'],
                item['price'],
                item['description'],
                item['image'],
                item['isGift'],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary(AddToCartController controller) {
    final total = controller.savedItemList.fold<double>(
      0.0,
      (sum, item) => sum + (item['price'] as double) * (item['qty'] as int),
    );
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const AppHeading(text: "Total"),
          Text(
            "Rs. ${total.toStringAsFixed(2)}",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: AppFamily.poppinsSemiBold,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
