import 'package:jv_scan_new/core/export/vm_export.dart';

class DrawerModel {
  String icon;
  String title;
  VoidCallback onTap;

  DrawerModel({required this.icon, required this.title, required this.onTap});
}

class WebViewPageModel {
  String url;
  String title;

  WebViewPageModel({required this.url, required this.title});
}

class UserDataModel {
  String name;
  String email;
  String password;
  String dob;
  String phoneNo;
  String countryCode;
  String type;

  UserDataModel(
      {required this.name,
      required this.email,
      required this.password,
      required this.dob,
      required this.phoneNo,
      required this.countryCode,
      required this.type});
}
