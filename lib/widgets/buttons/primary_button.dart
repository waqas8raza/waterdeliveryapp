import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.size,
  });
  final String text;
  final VoidCallback? onPressed;
  final Size? size;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: size?.width,
        height: size?.height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: onPressed == null
              ?  AppColors.button.withOpacity(0.5)
              : AppColors.button,
          borderRadius: BorderRadius.circular(4.0),
        ),
        child: DefaultTextStyle(
          style: const TextStyle(
              fontFamily: "Poppins-Medium",
              fontSize: 12,
              color: Color(0xffF8F8F8),
              fontWeight: FontWeight.w500),
          child: Text(text),
        ),
      ),
    );
  }
}
