import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

import '../../../utils/font_family.dart';
import '../../../widgets/elevated_container_widget.dart';

class QuotWidget extends StatelessWidget {
  final String title;
  final String value;
  final String? subTitle;
  const QuotWidget(
      {super.key, required this.title, required this.value, this.subTitle});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: appContainer(
          child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "$title ",
                  style: const TextStyle(
                      color: AppColors.textColor,
                      fontFamily: AppFamily.poppinsRegular,
                      fontSize: 14,
                      fontWeight: FontWeight.w400),
                ),
                Text(
                  " $value",
                  style: const TextStyle(
                      fontFamily: AppFamily.poppinsSemiBold,
                      fontSize: 14,
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
            subTitle != null
                ? Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      "$subTitle",
                      style: const TextStyle(
                          fontFamily: AppFamily.poppinsRegular,
                          fontSize: 10,
                          color: AppColors.textColor,
                          fontWeight: FontWeight.w300),
                    ),
                  )
                : const SizedBox()
          ],
        ),
      )),
    );
  }
}
