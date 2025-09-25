import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/extensions/build_context_extension.dart';
import 'package:waterdeliveryapp/extensions/space_sized_box_extension.dart';

import 'base_text_field.dart';

class AppTextField extends StatelessWidget {
  final String heading;
  final double? height;
  final bool? hideTitle;

  // final FocusNode? focusNode;
  final BaseTextField customTextField;
  final Color? headingColor;

  const AppTextField._({
    required this.heading,
    required this.customTextField,
    this.height,
    required this.hideTitle,
    this.headingColor = AppColors.black,
    // this.focusNode,
  });

  factory AppTextField.basic({
    Key? key,
    String? hintText,
    String? heading,
    TextEditingController? controller,
    FormFieldValidator<String>? validator,
    bool readOnly = false,
    bool enabled = true,
    TextInputType? keyboardType,
    Color textColor = AppColors.black,
    Widget? prefixIcon,
    String? suffixIcon,
    VoidCallback? onSuffixTap,
    TextAlign? textAlign,
    InputBorder? textFieldBorder,
    Function(String value)? onChange,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    Color fillColor = AppColors.background,
    Color borderColor = AppColors.white,
    int maxLines = 1,
    bool isRequiredField = true,
    int? maxLength,
    bool isRemoveFocus = true,
    double? height,
    Color suffixIconBackgroundColor = AppColors.transparent,
    EdgeInsets? prefixIconPadding,
    EdgeInsets? contentPadding,
    bool? hideTitle = false,
    FocusNode? focusNode,
    Color? headingColor,
  }) {
    return AppTextField._(
      heading: heading ?? 'Basic',
      height: height,
      hideTitle: hideTitle,
      headingColor: headingColor,
      customTextField: BaseTextField(
        hintText: hintText,
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        readOnly: readOnly,
        enabled: enabled,
        keyboardType: keyboardType,
        textColor: textColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        onSuffixTap: onSuffixTap,
        textAlign: textAlign,
        textFieldBorder: textFieldBorder,
        onChange: onChange,
        textCapitalization: textCapitalization,
        fillColor: fillColor,
        borderColor: borderColor,
        maxLines: maxLines,
        isRequiredField: isRequiredField,
        maxLength: maxLength,
        isRemoveFocus: isRemoveFocus,
        suffixIconBackgroundColor: suffixIconBackgroundColor,
        prefixIconPadding: prefixIconPadding,
        contentPadding: contentPadding,
      ),
    );
  }

  factory AppTextField.password({
    Key? key,
    String? hintText,
    double? height,
    String? heading,
    TextEditingController? controller,
    FormFieldValidator<String>? validator,
    bool readOnly = false,
    bool enabled = true,
    TextInputType? keyboardType,
    Color textColor = AppColors.black,
    Widget? prefixIcon,
    String? suffixIcon,
    VoidCallback? onSuffixTap,
    TextAlign? textAlign,
    InputBorder? textFieldBorder,
    Function(String value)? onChange,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    Color fillColor = AppColors.background,
    Color borderColor = AppColors.white,
    int maxLines = 1,
    bool isRequiredField = true,
    int? maxLength,
    bool isRemoveFocus = true,
    Color suffixIconBackgroundColor = AppColors.transparent,
    EdgeInsets? prefixIconPadding,
    EdgeInsets? contentPadding,
    bool? hideTitle = false,
    FocusNode? focusNode,
    Color? headingColor,
  }) {
    return AppTextField._(
      heading: heading ?? 'Password',
      height: height,
      hideTitle: hideTitle,
      headingColor: headingColor,
      customTextField: BaseTextField(
        hintText: hintText,
        controller: controller,
        focusNode: focusNode,
        isPasswordField: true,
        validator: validator,
        readOnly: readOnly,
        enabled: enabled,
        keyboardType: keyboardType,
        textColor: textColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        onSuffixTap: onSuffixTap,
        textAlign: textAlign,
        textFieldBorder: textFieldBorder,
        onChange: onChange,
        textCapitalization: textCapitalization,
        fillColor: fillColor,
        borderColor: borderColor,
        maxLines: maxLines,
        isRequiredField: isRequiredField,
        maxLength: maxLength,
        isRemoveFocus: isRemoveFocus,
        suffixIconBackgroundColor: suffixIconBackgroundColor,
        prefixIconPadding: prefixIconPadding,
        contentPadding: contentPadding,
      ),
    );
  }

  factory AppTextField.email({
    Key? key,
    String? hintText,
    String? heading,
    TextEditingController? controller,
    FormFieldValidator<String>? validator,
    bool readOnly = false,
    bool enabled = true,
    TextInputType? keyboardType,
    Color textColor = AppColors.black,
    Widget? prefixIcon,
    String? suffixIcon,
    VoidCallback? onSuffixTap,
    TextAlign? textAlign,
    InputBorder? textFieldBorder,
    Function(String value)? onChange,
    TextCapitalization textCapitalization = TextCapitalization.sentences,
    Color fillColor = AppColors.background,
    Color borderColor = AppColors.white,
    int maxLines = 1,
    bool isRequiredField = true,
    int? maxLength,
    bool isRemoveFocus = true,
    double? height,
    Color suffixIconBackgroundColor = AppColors.transparent,
    EdgeInsets? prefixIconPadding,
    EdgeInsets? contentPadding,
    bool? hideTitle = false,
    FocusNode? focusNode,
    Color? headingColor,
  }) {
    return AppTextField._(
      heading: heading ?? 'Email',
      height: height,
      hideTitle: hideTitle,
      headingColor: headingColor,
      customTextField: BaseTextField(
        hintText: hintText,
        controller: controller,
        focusNode: focusNode,
        validator: validator,
        readOnly: readOnly,
        enabled: enabled,
        keyboardType: TextInputType.emailAddress,
        textColor: textColor,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        onSuffixTap: onSuffixTap,
        textAlign: textAlign,
        textFieldBorder: textFieldBorder,
        onChange: onChange,
        textCapitalization: textCapitalization,
        fillColor: fillColor,
        borderColor: borderColor,
        maxLines: maxLines,
        isRequiredField: isRequiredField,
        maxLength: maxLength,
        isRemoveFocus: isRemoveFocus,
        suffixIconBackgroundColor: suffixIconBackgroundColor,
        prefixIconPadding: prefixIconPadding,
        contentPadding: contentPadding,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!(hideTitle ?? false)) ...[
          Text(
            heading,
            style: context.bodySmall
                ?.copyWith(fontWeight: FontWeight.bold, color: headingColor),
          ),
          8.0.verticalSpace,
        ],
        SizedBox(height: height, child: customTextField),
      ],
    );
  }
}
