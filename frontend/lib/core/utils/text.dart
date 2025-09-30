import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jv_scan_new/core/constants/color_constants.dart';

Text outfitText(
    {required String text,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    int? maxLines,
    List<Shadow>? shadows,
    TextAlign? textAlign,
    double? height}) {
  return Text(
    text,
    overflow: maxLines != null ? TextOverflow.ellipsis : null,
    textAlign: textAlign,
    maxLines: maxLines,
    textScaleFactor: 1,
    style: GoogleFonts.outfit(
      textStyle: TextStyle(
        shadows: shadows,
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        height: height,
      ),
    ),
  );
}

TextStyle outfitStyle(
    {Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    TextDecoration? decoration,
    TextOverflow? overflow}) {
  return GoogleFonts.outfit(
    textStyle: TextStyle(
      overflow: overflow,
      color: color ?? white,
      fontSize: fontSize,
      fontWeight: fontWeight,
      decoration: decoration,
    ),
  );
}

TextStyle get disableTextFiledTextStyle => outfitStyle(
      color: grey9,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    );
TextStyle get textFiledTextStyle => outfitStyle(
      color: black,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    );
