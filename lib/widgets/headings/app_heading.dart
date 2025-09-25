import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/utils/font_family.dart';

class AppHeading extends StatelessWidget {
  final String text;
  final double fontSize;
  const AppHeading({
    required this.text,
    this.fontSize = 16,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Align(
        alignment: Alignment.topLeft,
        child: Text(
          text,
          style: TextStyle(
              fontFamily: AppFamily.poppinsSemiBold,
              fontSize: fontSize,
              height: 0.6,
              color: AppColors.textColor,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
