import 'package:flutter/material.dart';
import 'package:jv_scan_new/core/constants/color_constants.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Padding
const padding = EdgeInsets.only(top: 16, right: 16, left: 16);
const paddingH = EdgeInsets.symmetric(horizontal: 16);
const paddingV = EdgeInsets.symmetric(vertical: 16);
const paddingA = EdgeInsets.all(16);
const padding41 = EdgeInsets.symmetric(horizontal: 41);

// CustomLoader
Widget customLoader() {
  return const Center(child: CircularProgressIndicator(color: primaryColor, backgroundColor: secondaryColor));
}

// WebViewLink
const aboutUs = 'https://www.jvscan.com/';
const faqs = 'https://www.jvscan.com/contact-us';
const privacyPolicy = 'https://www.jvscan.com/privacy-policy';
const resource = 'https://www.jvscan.com/wellness';

// razorpay

// const showData = "completed";
const showData = "active";
