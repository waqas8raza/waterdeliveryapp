import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

void showToast(String message) {
  Fluttertoast.showToast(
    msg: message,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: AppColors.button,
    textColor: Colors.white,
    fontSize: 16.0,
  );
}
