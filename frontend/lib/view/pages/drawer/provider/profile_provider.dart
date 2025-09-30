// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:jv_scan_new/core/constants/constants.dart';
import 'package:jv_scan_new/core/constants/toast_msg.dart';
import 'package:jv_scan_new/core/model/get_me_model.dart';
import 'package:jv_scan_new/core/services/api_helper.dart';
import 'package:jv_scan_new/core/utils/custom_print.dart';

class ProfileProvider extends ChangeNotifier {
  bool loader = false;

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  String get getUsername => getUserDataModel?.data?.user?.name ?? "";

  String get getEmail => getUserDataModel?.data?.user?.email ?? "";

  String get getMobile => getUserDataModel?.data?.user?.mobile ?? "";
  Subscription? get getSubscription => getUserDataModel?.data?.subscription;
  GetMeModel? getUserDataModel;

  Future<void> getProfile() async {
    setLoader(true);
    notifyListeners();
    var response = await ApiHelper.apiHelper.getUserData();
    customPrint("$response");
    if (response?.statusCode == 200) {
      setLoader(false);
      getUserDataModel = GetMeModel.fromJson(response?.data);
      customPrint("Profile Data : $getUserDataModel");
      mobileNumber = getUserDataModel?.data?.user?.mobile ?? '';
      notifyListeners();
    } else {
      setLoader(false);
      notifyListeners();
      // snackBar(context: navigatorKey.currentState!.context, message: response?.statusMessage ?? '');
    }
    notifyListeners();
  }

  String countryName = "";

  setCountryName(value) {
    countryName = value;
    notifyListeners();
  }

  String cityName = "";

  setCityName(value) {
    cityName = value;
    notifyListeners();
  }

  String stateName = "";

  setStateName(value) {
    stateName = value;
    notifyListeners();
  }

  String? mobileNumber;

  setMobile(value) {
    mobileNumber = value;
    customPrint("========$mobileNumber");
    notifyListeners();
  }

  String countryCode = "+91";

  setCountryCode(value) {
    countryCode = value;
    notifyListeners();
  }

  Future<void> updateData(
      {required String username,
      required String phone_no,
      required String cCode,
      required String email}) async {
    setLoader(true);
    notifyListeners();
    var response = await ApiHelper.apiHelper
        .editUserData(username: username, phone_no: phone_no, cCode: cCode, email: email);
    customPrint("response?.statusCode${response?.statusCode}");
    customPrint("response?.statusMessage${response?.statusMessage}");
    if (response?.data['status'] == "success") {
      showToast(msg: "Profile Update Successfully");
      GetMeModel model = GetMeModel(data: Data(user: UserModel.fromJson(response?.data['data'])));
      Navigator.of(navigatorKey.currentState!.context).pop();
      getUserDataModel?.data?.user = model.data?.user;
      notifyListeners();
      setLoader(false);
    } else {
      setLoader(false);
      notifyListeners();
    }
  }

  iniValue() {
    setLoader(false);
    notifyListeners();
  }
}
