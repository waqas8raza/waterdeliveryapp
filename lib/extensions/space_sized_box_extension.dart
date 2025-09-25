import 'package:flutter/material.dart';

extension SpaceSizedBoxExtension on double {
  Widget get verticalSpace => SizedBox(height: this);
  Widget get horizontalSpace => SizedBox(width: this);
}
