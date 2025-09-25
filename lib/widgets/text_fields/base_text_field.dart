import 'package:flutter/material.dart';
import 'package:waterdeliveryapp/constants/app_strings.dart';
import 'package:waterdeliveryapp/constants/constants.dart';
import 'package:waterdeliveryapp/extensions/build_context_extension.dart';

class BaseTextField extends StatefulWidget {
  const BaseTextField({
    super.key,
    this.hintText,
    this.controller,
    this.isPasswordField = false,
    this.validator,
    this.readOnly = false,
    this.enabled = true,
    this.keyboardType,
    this.textColor = AppColors.black,
    this.suffixIcon,
    this.onSuffixTap,
    this.textAlign,
    this.textFieldBorder,
    this.onChange,
    this.textCapitalization = TextCapitalization.sentences,
    this.fillColor = AppColors.background,
    this.borderColor = AppColors.white,
    this.maxLines = 1,
    this.prefixIcon,
    this.onTap,
    this.isShadow = false,
    this.isRequiredField = true,
    this.maxLength,
    this.isRemoveFocus = true,
    this.suffixIconBackgroundColor,
    this.borderRadius,
    this.prefixIconPadding,
    this.contentPadding,
    this.focusNode,
  });

  final String? hintText;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final bool isPasswordField;
  final EdgeInsets? prefixIconPadding;
  final EdgeInsets? contentPadding;
  final FormFieldValidator<String>? validator;
  final bool readOnly;
  final bool enabled;
  final bool isShadow;
  final TextInputType? keyboardType;
  final Color textColor, fillColor, borderColor;
  final Color? suffixIconBackgroundColor;
  final Widget? prefixIcon;
  final String? suffixIcon;
  final VoidCallback? onSuffixTap, onTap;
  final TextAlign? textAlign;
  final InputBorder? textFieldBorder;
  final Function(String value)? onChange;
  final TextCapitalization textCapitalization;
  final int maxLines;
  final bool isRequiredField;
  final int? maxLength;
  final bool isRemoveFocus;
  final BorderRadius? borderRadius;

  @override
  State<BaseTextField> createState() => _BaseTextFieldState();
}

class _BaseTextFieldState extends State<BaseTextField> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: widget.onTap,
      onTapOutside: widget.isRemoveFocus
          ? (e) {
              FocusManager.instance.primaryFocus?.unfocus();
            }
          : null,
      style: context.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
      cursorColor: widget.textColor,
      readOnly: widget.readOnly,
      enabled: widget.enabled,
      controller: widget.controller,
      onChanged: widget.onChange,
      maxLength: widget.maxLength,
      textCapitalization: widget.textCapitalization,
      textAlign: widget.textAlign ?? TextAlign.start,
      keyboardType: widget.keyboardType,
      maxLines: widget.maxLines,
      minLines: 1,
      validator: widget.validator ??
          (value) => value!.trim().isEmpty
              ? widget.isRequiredField
                  ? "${widget.hintText ?? ''} ${AppStrings.cannotBeEmpty}"
                  : null
              : null,
      obscureText: widget.isPasswordField ? _hidePassword : false,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        isCollapsed: true,
        prefixIcon: widget.prefixIcon != null
            ? Padding(
                padding: widget.prefixIconPadding ?? EdgeInsets.all(12),
                child: widget.prefixIcon,
              )
            : null,
        suffixIcon: widget.isPasswordField
            ? _hidePasswordIcon()
            : widget.suffixIcon != null
                ? Padding(
                    padding: const EdgeInsets.all(6),
                    child: InkWell(
                      onTap: widget.onSuffixTap,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 38,
                        width: 38,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: widget.suffixIconBackgroundColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Image.asset(
                          widget.suffixIcon!,
                         // colorFilter: AppColors.primaryColor.filter(),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  )
                : null,
        hintText: widget.hintText,
        hintStyle: context.bodyLarge!.copyWith(
          color: AppColors.grey,
          fontWeight: FontWeight.w500,
        ),
        fillColor: widget.enabled ? widget.fillColor : Colors.grey.shade300,
        filled: true,
        counter: const Offstage(),
        contentPadding: widget.contentPadding ??
            EdgeInsets.symmetric(
                horizontal: context.width * .04,
                vertical: context.height * .019),
        errorBorder: _inputBorder(),
        focusedErrorBorder: _inputBorder(),
        enabledBorder: _inputBorder(),
        disabledBorder: _inputBorder(),
        focusedBorder: _inputBorder(),
        border: _inputBorder(),
      ),
    );
  }

  InputBorder _inputBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: widget.borderColor),
      borderRadius:
          widget.borderRadius ?? BorderRadius.all(Radius.circular(12.0)),
    );
  }

  void _toggleHidePassword() {
    setState(() {
      _hidePassword = !_hidePassword;
    });
  }

  Widget _hidePasswordIcon() {
    return IconButton(
      onPressed: _toggleHidePassword,
      icon: Icon(
        _hidePassword ? Icons.visibility_off : Icons.visibility,
        color: AppColors.primaryColor,
      ),
    );
  }
}
