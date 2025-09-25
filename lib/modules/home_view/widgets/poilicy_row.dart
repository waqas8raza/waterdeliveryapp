import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

import '../../../utils/font_family.dart';

class PolicyRow extends StatelessWidget {
  final String text;
  const PolicyRow({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 14.0, bottom: 5),
      child: Row(
        children: [
          Container(
            height: 10,
            width: 10,
            decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(
                  10,
                )),
          ),
          const SizedBox(
            width: 10,
          ),
          Text(
            text,
            style: const TextStyle(
                fontFamily: AppFamily.poppinsRegular,
                fontWeight: FontWeight.w400,
                fontSize: 12),
          )
        ],
      ),
    );
  }
}
