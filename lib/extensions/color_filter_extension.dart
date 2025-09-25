import 'package:flutter/material.dart';

extension ColorExtenshion on Color {
  ColorFilter filter() {
    return ColorFilter.mode(this, BlendMode.srcIn);
  }
}
