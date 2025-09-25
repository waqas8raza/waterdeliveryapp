// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:waterdeliveryapp/constants/app_images.dart';
// import 'package:waterdeliveryapp/constants/constants.dart';
// import 'package:waterdeliveryapp/modules/auth/service/auth_service.dart';
// import 'package:waterdeliveryapp/modules/orders/controller/cylinder_controller.dart';
// import 'package:waterdeliveryapp/modules/orders/models/order_model.dart';
// import 'package:waterdeliveryapp/modules/orders/service/order_service.dart';
// import 'package:waterdeliveryapp/utils/input_validator.dart';

// import '../../../widgets/buttons/primary_button.dart';
// import '../../../widgets/text_fields/app_text_field.dart';
// import '../../utils/app_loader.dart';
// import '../../widgets/app_app_bar.dart';

// class GasgoOrderView extends StatelessWidget {
//   GasgoOrderView({super.key});

//   final textController = TextEditingController(text: "0.0");
//   final CylinderController controller = Get.put(CylinderController());
//   final loader = Get.find<LoadingController>();

//   final formKey = GlobalKey<FormState>();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: const AppAppBar(title: "Water Order"),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),
//           Expanded(
//             child: Card(
//               elevation: 6,
//               child: Container(
//                 width: double.infinity,
//                 decoration: const BoxDecoration(
//                   color: AppColors.cardColor,
//                   boxShadow: [BoxShadow(offset: Offset(0, 0))],
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 14.0),
//                   child: Form(
//                     key: formKey,
//                     child: Column(
//                       children: [
//                         Image.asset(
//                           AppImages.appLogo,
//                           height: 200.h,
//                           width: 200.w,
//                         ),
//                         const SizedBox(height: 20),
//                         AppTextField.basic(
//                           keyboardType: TextInputType.number,
//                           controller: textController,
//                           heading: "Bottel Capacity",
//                           validator: (value) =>
//                               AppValidator.validateField(value),
//                           hintText: "Bottel capacity in Liter i.e 4, 5",
//                         ),
//                         const SizedBox(height: 30),

//                         const SizedBox(height: 20),

//                         PrimaryButton(
//                           size: const Size(double.infinity, 40),
//                           text: loader.isLoading.value ? '' : "Place Order",
//                           onPressed: loader.isLoading.value
//                               ? null
//                               : () async {
//                                   if (formKey.currentState!.validate()) {
//                                     loader.show();

//                                     try {
//                                       String generateOrderId() {
//                                         final random = DateTime.now()
//                                             .millisecondsSinceEpoch
//                                             .remainder(1000000);
//                                         return random.toString().padLeft(
//                                           6,
//                                           '0',
//                                         ); // Always 6 digits
//                                       }

//                                       final currentUser =
//                                           AuthService.getCurrentUser();
//                                       if (currentUser == null) {
//                                         Get.snackbar(
//                                           'Error',
//                                           'User not logged in',
//                                         );
//                                         return;
//                                       }

//                                       final userData =
//                                           await AuthService.getUserData(
//                                             currentUser.uid,
//                                           );
//                                       if (userData == null) {
//                                         Get.snackbar(
//                                           'Error',
//                                           'User data not found',
//                                         );
//                                         return;
//                                       }

//                                       final order = OrderModel(
//                                         userId:
//                                             AuthService.getCurrentUser()!.uid,
//                                         orderId: generateOrderId(),
//                                         deviceToken: "dhdhdhh",
                                        
//                                         status: 'Pending',
//                                         user: userData, products: [],
//                                       );

//                                       await OrderService.createOrder(order);
//                                       textController.clear(); // Optional reset
//                                     } catch (e) {
//                                       Get.snackbar(
//                                         'Error',
//                                         'Failed to place order',
//                                       );
//                                     } finally {
//                                       loader.hide();
//                                     }
//                                   }
//                                 },
//                         ),

//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
