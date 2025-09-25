import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class PoppinsText extends Text {
  PoppinsText(
    super.data, {
    super.key,
    super.textAlign,
    super.maxLines,
    Color? color,
    double? height,
    double? letterSpacing,
    double size = 14,
    double weight = 400,
    TextDecoration? decoration,
    TextOverflow? textOverflow,
  }) : super(
          style: TextStyle(
            fontFamily: 'Poppins',
            color: color,
            fontSize: size,
            height: height,
            overflow: textOverflow,
            decoration: decoration,
            decorationColor: color,
            letterSpacing: letterSpacing,
            fontVariations: [FontVariation.weight(weight)],
          ),
        );
}

class PoppinsTextSpan extends TextSpan {
  PoppinsTextSpan({
    super.text,
    super.children,
    super.recognizer,
    Color? color,
    double size = 14,
    double weight = 400,
    TextDecoration? decoration,
  }) : super(
          style: TextStyle(
            fontFamily: 'Poppins',
            color: color,
            fontSize: size,
            decoration: decoration,
            decorationColor: color,
            fontVariations: [FontVariation.weight(weight)],
          ),
        );
}
