import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:upsi_accounting/app/utils/constant.dart';
import 'package:upsi_accounting/app/utils/util.dart';


class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.isRequired = false,
    this.controller,
    this.validator,
    this.onChanged,
    this.initialValue,
    this.readOnly = false,
    this.enabled = true,
    this.obscureText = false,
    this.autoFormatLeadingDecimal = false,
    this.focusNode,
    this.onFieldSubmitted,
    this.customTextFormFieldTheme = CustomTextFormFieldTheme.edit,
    this.inputDecoration,
    this.keyboardType,
    this.marginBottom = 16,
    this.autoValidateMode,
    this.inputFormatter,
    this.maxLines,
    this.showOptional,
    this.textInputAction,
    this.onTap,
    this.formFieldKey,
    this.disable = false,
    this.titleStyle,
    this.onEditingComplete,
    this.autoCorrect = true,
    this.autofillHints,
    this.textAlign = TextAlign.start,
    this.removeLeadingZero = true,
    this.isError = false,
    this.hintText,
  });

  final bool? isRequired;
  final String? initialValue;
  final bool readOnly;
  final bool enabled;
  final bool obscureText;
  final bool autoFormatLeadingDecimal;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final FocusNode? focusNode;
  final void Function(String)? onFieldSubmitted;
  final CustomTextFormFieldTheme? customTextFormFieldTheme;
  final InputDecoration? inputDecoration;
  final TextInputType? keyboardType;
  final double? marginBottom;
  final AutovalidateMode? autoValidateMode;
  final List<TextInputFormatter>? inputFormatter;
  final int? maxLines;
  final bool? showOptional;
  final TextInputAction? textInputAction;
  final void Function()? onTap;
  final Key? formFieldKey;
  final bool disable;
  final TextStyle? titleStyle;
  final void Function()? onEditingComplete;
  final bool autoCorrect;
  final Iterable<String>? autofillHints;
  final TextAlign textAlign;
  final bool removeLeadingZero;
  final bool isError;
  final String? hintText;

  void onValueChanged(String value) {
    var formattedValue = value;
    if (autoFormatLeadingDecimal &&
        formattedValue.shouldFormatLeadingDecimal()) {
      formattedValue = value.formatLeadingDecimal();
    }

    if (formattedValue.shouldFormatLeadingZero() && removeLeadingZero) {
      formattedValue = value.removeLeadingZero();
    }

    if (formattedValue != value) {
      controller?.text = formattedValue;
      controller?.selection = TextSelection.fromPosition(
        TextPosition(
          offset: controller!.text.length,
        ),
      );
    }

    onChanged?.call(formattedValue);
  }

  EdgeInsetsGeometry buildLeftPadding() {
    return EdgeInsets.only(
      left: 12.sp,
    );
  }

  EdgeInsetsGeometry buildRightPadding() {
    return EdgeInsets.only(
      right: 12.sp,
    );
  }

  Widget buildTextField(BuildContext context) {
    final theme = Theme.of(context);
    if (customTextFormFieldTheme == CustomTextFormFieldTheme.display) {
      return Text(
        initialValue ?? '',
        style: theme.textTheme.bodyMedium,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.sp),
      child: TextFormField(
        obscuringCharacter: "●",
        onTap: onTap,
        key: formFieldKey,
        textInputAction: textInputAction,
        enabled: enabled,
        autocorrect: autoCorrect,
        obscureText: obscureText,
        initialValue: initialValue,
        readOnly: readOnly,
        onChanged: onValueChanged,
        onEditingComplete: onEditingComplete,
        onFieldSubmitted: onFieldSubmitted,
        controller: controller,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontSize: 16.sp,
          color: CustomColors.textDefault,
          fontWeight: FontWeight.w400,
        ),
        autofillHints: autofillHints,
        validator: validator,
        focusNode: focusNode,
        textAlign: textAlign,
        decoration: inputDecoration?.copyWith(
              prefix: Padding(
                padding: buildRightPadding(),
                child: inputDecoration?.suffix,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 10.sp),
              fillColor: disable
                  ? CustomColors.textfieldDisabled
                  : isError
                      ? CustomColors.surfaceCriticalSubdued
                      : Colors.white,
              filled: true,
              suffix: Padding(
                padding: buildLeftPadding(),
                child: inputDecoration?.suffix,
              ),
            ) ??
            InputDecoration(
              fillColor: Colors.white,
              filled: true,
              prefix: Padding(
                padding: buildRightPadding(),
              ),
              suffix: Padding(
                padding: buildLeftPadding(),
              ),
              // contentPadding: EdgeInsets.symmetric(
              //   vertical: MediaQuery.of(context).size.height / 45,
              // ),
              hintText: hintText ?? "",
              contentPadding: EdgeInsets.symmetric(vertical: 16.sp),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.sp),
                borderSide: const BorderSide(
                  width: 1.0,
                  color: CustomColors.actionCriticalDefault,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.sp),
                borderSide: const BorderSide(
                  color: CustomColors.borderDefault,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.sp),
                borderSide: const BorderSide(
                  color: CustomColors.borderDefault,
                  width: 2.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.sp),
                borderSide: const BorderSide(
                  color: CustomColors.borderDefault,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.sp),
                borderSide: const BorderSide(
                  color: CustomColors.borderDefault,
                ),
              ),
            ),
        keyboardType: keyboardType,
        autovalidateMode: autoValidateMode,
        inputFormatters: inputFormatter,
        maxLines: maxLines,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildTextField(context);
  }
}
