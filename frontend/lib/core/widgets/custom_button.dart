import 'package:flutter/material.dart';
import 'package:jv_scan_new/core/constants/color_constants.dart';
import 'package:jv_scan_new/core/utils/text.dart';

Widget customElevatedButton(
    {required String title, required VoidCallback onTap, Color color = primaryColor}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      height: 58,
      decoration: ShapeDecoration(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      alignment: Alignment.center,
      child: outfitText(
          text: title,
          color: (color == primaryColor) ? white : primaryColor,
          fontSize: 16,
          fontWeight: FontWeight.w500),
    ),
  );
}
