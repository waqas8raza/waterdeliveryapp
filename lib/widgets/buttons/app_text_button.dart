import 'package:flutter/material.dart';

import 'base_button.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.size,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final Size? size;

  @override
  Widget build(BuildContext context) {
    return BaseButton(
      onPressed: onPressed,
      backgroundColor: Colors.transparent,
      foregroundColor: Theme.of(context).primaryColor,
      size: size,
      child: child,
    );
  }
}
