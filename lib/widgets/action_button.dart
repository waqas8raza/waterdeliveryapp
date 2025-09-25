// import 'package:flutter/material.dart';
// import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';

// import '../core/constants/constants.dart';

// class ActionsButton extends StatelessWidget {
//   final String title;
//   final Widget image;
//   final Callback? onPressed;
//   const ActionsButton(
//       {super.key, required this.image, required this.title, this.onPressed});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onPressed,
//       child: Card(
//         color: AppColors.cardColor,
//         elevation: 3,
//         shadowColor: Colors.white,
//         shape: const BeveledRectangleBorder(),
//         child: SizedBox(
//           height: 46,
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 image,
//                 const SizedBox(
//                   width: 5,
//                 ),
//                 Text(
//                   title,
//                   style: const TextStyle(
//                       fontFamily: "Poppins-Medium",
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
