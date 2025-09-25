import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';



class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.onTap,
    required this.text,
    this.size,
  });

  final VoidCallback? onTap;
  final Size? size;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size?.height,
        width: size?.width,
        decoration: BoxDecoration(
          color: const Color(0xffFA921F).withOpacity(0.2),
          border: Border.all(color: const Color(0xffFA921F)),
          borderRadius: BorderRadius.circular(4), // Adjust for rounded corners
        ),
        alignment: Alignment.center, // Center the child within the container
        child: DefaultTextStyle(
          style: TextStyle(
              fontFamily: "Poppins-Medium",
              fontSize: 12,
              color: AppColors.buttonColor,
              fontWeight: FontWeight.w500),
          child: Text(text),
        ),
      ),
    );
  }
}
