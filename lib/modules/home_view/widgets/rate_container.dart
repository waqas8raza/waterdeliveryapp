import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

import '../../../widgets/elevated_container_widget.dart';
import '../../../widgets/headings/app_sub_heading.dart';
import '../../../widgets/headings/text_field_heading.dart';

class RatesCard extends StatelessWidget {
  final String title;
  final String subTitle;
  const RatesCard({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: appContainer(
        child: Column(
          children: [
            AppSubHeading(text: title),
            Divider(
              color: AppColors.buttonColor.withOpacity(0.4),
              height: 3,
            ),
            const SizedBox(height: 3),
            TextFieldHeading(
              text: "$subTitle ",
              fontSize: 14,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
