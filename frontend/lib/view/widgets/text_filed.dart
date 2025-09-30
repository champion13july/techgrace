import 'package:flutter/material.dart';
import 'package:jv_scan_new/core/constants/color_constants.dart';
import 'package:jv_scan_new/core/utils/text.dart';

hideKeyboard() {
  return FocusManager.instance.primaryFocus?.unfocus();
}

Widget customTextFiled({
  String? label,
  String? hintText,
  FormFieldValidator? validator,
  TextInputType? keyboardType,
  TextEditingController? controller,
  bool? hasError,
  Widget? suffixIcon,
  Widget? prefixIcon,
  bool? isDisable,
  bool? isSelected,
  int? maxLength,
  int? lines,
  ValueChanged<String>? onChanged,
  VoidCallback? onTap,
  bool? readOnly,
  EdgeInsetsGeometry? contentPadding,
  BorderRadius? borderRadius,
  Color? hintTextColor,
  TextCapitalization? textCapitalization,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType ?? TextInputType.text,
    style: isDisable == true ? disableTextFiledTextStyle : textFiledTextStyle,
    validator: validator,
    onChanged: onChanged,
    onTap: onTap,
    readOnly: readOnly ?? false,
    minLines: lines,
    maxLines: lines,
    maxLength: maxLength,
    textCapitalization: textCapitalization ?? TextCapitalization.none,
    decoration: getTextFiledDecoration(
      suffixIcon: suffixIcon,
      hintText: hintText,
      label: label,
      prefixIcon: prefixIcon,
      hasError: hasError,
      isDisable: isDisable,
      isSelected: isSelected,
      contentPadding: contentPadding,
      borderRadius: borderRadius,
      hintTextColor: hintTextColor,
    ),
  );
}

Widget customDropDownFiled(
    {String? label,
    String? hintText,
    FormFieldValidator? validator,
    TextInputType? keyboardType,
    TextEditingController? controller,
    Widget? suffixIcon,
    bool? hasError,
    bool? readOnly,
    String? value,
    bool? isDisable,
    required ValueChanged onChanged,
    required List<DropdownMenuItem> items}) {
  return DropdownButtonFormField(
    value: value,
    onChanged: onChanged,
    items: items,
    style: isDisable == true ? disableTextFiledTextStyle : textFiledTextStyle,
    borderRadius: BorderRadius.circular(16),
    validator: validator,
    decoration: getTextFiledDecoration(
      suffixIcon: suffixIcon,
      hintText: hintText,
      label: label,
      hasError: hasError,
      isDisable: isDisable,
    ),
  );
}

DropdownMenuItem customDropDownMenuItem({required String title, required String value}) {
  return DropdownMenuItem(
    value: value,
    child: outfitText(
      text: title,
      color: black,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  );
}

getTextFiledDecoration(
    {String? label,
    Widget? suffixIcon,
    Widget? prefixIcon,
    String? hintText,
    bool? hasError,
    bool? isDisable,
    bool? isSelected,
    EdgeInsetsGeometry? contentPadding,
    BorderRadius? borderRadius,
    Color? hintTextColor}) {
  return InputDecoration(
    enabled: !(isDisable ?? false),
    floatingLabelBehavior: FloatingLabelBehavior.always,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    suffixIconConstraints: const BoxConstraints(minHeight: 24, minWidth: 24),
    labelStyle: outfitStyle(
      fontSize: 22,
      fontWeight: FontWeight.w400,
      color: hasError == true ? errorColor : systemColor,
    ),
    labelText: label,
    hintText: hintText,
    hintStyle: outfitStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: hintTextColor ?? grey9,
    ),
    errorStyle: outfitStyle(
      color: errorColor,
      fontWeight: FontWeight.w400,
      fontSize: 12,
    ),
    filled: isSelected,
    fillColor: secondaryColor,
    contentPadding: contentPadding,
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: primaryColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: isSelected == true ? primaryColor : systemColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: errorColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: errorColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: systemColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: isSelected == true ? primaryColor : systemColor, width: 1.5),
      borderRadius: borderRadius ?? BorderRadius.circular(16),
    ),
    counterStyle: const TextStyle(fontSize: 0),
    counterText: "",
  );
}
