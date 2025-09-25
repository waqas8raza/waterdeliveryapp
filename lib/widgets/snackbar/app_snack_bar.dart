import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';

class AppSnackbar {
  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Named constructor for error snackbar
  AppSnackbar.error({
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    _showSnackbar(
      message: message,
      backgroundColor: AppColors.red,
      duration: duration,
    );
  }

  /// Named constructor for info snackbar
  AppSnackbar.info({
    required String message,
    Duration duration = const Duration(seconds: 3),
  }) {
    _showSnackbar(
      message: message,
      backgroundColor: AppColors.primaryColor,
      duration: duration,
    );
  }

  /// Private method to show the snackbar
  void _showSnackbar({
    required String message,
    required Color backgroundColor,
    required Duration duration,
  }) {
    final snackbar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: backgroundColor,
      duration: duration,
    );

    scaffoldMessengerKey.currentState?.showSnackBar(snackbar);
  }
}
