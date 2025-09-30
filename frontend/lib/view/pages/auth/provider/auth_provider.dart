// ignore_for_file: use_build_context_synchronously

import 'package:jv_scan_new/core/model/get_me_model.dart';

import '../../../../core/export/vm_export.dart';

class AuthenticationProvider extends ChangeNotifier {
  bool loader = false;

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  bool loaderResend = false;

  setLoaderResend(value) {
    loaderResend = value;
    notifyListeners();
  }

  String otp = "";

  setOtp(value) {
    otp = value;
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

  int secondsRemaining = 60;
  Timer? timer;
  DateTime? pickedDate;

  // TextEditingController dateController = TextEditingController();

  setDOB(DateTime? value) {
    pickedDate = value;
    notifyListeners();
    // if (value != null) {
    //   pickedDate = value;
    //   notifyListeners();
    //   // dateController = TextEditingController(text: DateFormat('yyyy-MM-dd').format(value));
    //   notifyListeners();
    // }
    // else {
    //   dateController = TextEditingController(text: "");
    //   notifyListeners();
    // }
  }

  String mobileNumber = "";

  setMobile(value) {
    mobileNumber = value;
    customPrint(mobileNumber);
    notifyListeners();
  }

  String signInMobileNumber = "";

  setSignInMobile(value) {
    signInMobileNumber = value;
    customPrint(signInMobileNumber);
    notifyListeners();
  }

  String forgetMobileNumber = "";

  setForgetMobile(value) {
    forgetMobileNumber = value;
    customPrint(forgetMobileNumber);
    notifyListeners();
  }

  String countryCode = "+91";

  setCountryCode(value) {
    countryCode = value;
    notifyListeners();
  }

  String signInCountryCode = "+91";

  setSignInCountryCode(value) {
    signInCountryCode = value;
    notifyListeners();
  }

  String forgetCountryCode = "+91";

  setForgetCountryCode(value) {
    forgetCountryCode = value;
    notifyListeners();
  }

  setTimer() {
    timer?.cancel();
    secondsRemaining = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining != 0) {
        secondsRemaining--;
        notifyListeners();
      }
    });
    notifyListeners();
  }

  cancelTimer() {
    timer?.cancel();
    notifyListeners();
  }

  Future<void> login({required String phone_no, required String password, required String cCode}) async {
    setLoader(true);
    GetMeModel existUserModel =
        await ApiHelper.apiHelper.login(phone_no: phone_no, password: password, cCode: cCode);
    if (existUserModel.status == "success") {
      await ShrHelper.shrHelper.setUserData(
          token: existUserModel.data?.token ?? "",
          user_name: existUserModel.data?.user?.name ?? '',
          email: existUserModel.data?.user?.email ?? '',
          user_id: (existUserModel.data?.user?.userId ?? '').toString());
      await ShrHelper.shrHelper.getUserData();
      navigatorKey.currentState!.context.read<ProfileProvider>().getProfile();
      Navigator.of(navigatorKey.currentState!.context)
          .pushNamedAndRemoveUntil(AppRoutes.homeScreen, (route) => false);
      notifyListeners();
      setLoader(false);
    } else {
      customPrint("${existUserModel.message}");
      snackBar(context: navigatorKey.currentState!.context, message: "${existUserModel.message}");
      setLoader(false);
    }
  }

  Future<void> loginOld({required String userNameEmail, required String password}) async {
    setLoader(true);
    ExistUserOldModel existUserModel =
        await ApiHelper.apiHelper.loginOld(emailUserName: userNameEmail, password: password);
    if (existUserModel.status == "success") {
      ShrHelper.shrHelper.setUserData(
          token: existUserModel.result?.token ?? "",
          user_name: existUserModel.result?.userName ?? '',
          email: existUserModel.result?.email ?? '',
          user_id: (existUserModel.result?.userId ?? '').toString());
      notifyListeners();
      Navigator.of(navigatorKey.currentState!.context).pushReplacementNamed(AppRoutes.homeScreen);
      // var res = await ApiHelper.apiHelper.editUserDataOld(
      //     username: existUserModel.result?.userName ?? '',
      //     phone_no: "",
      //     city: "India",
      //     cCode: "",
      //     email: existUserModel.result?.email ?? '',
      //     country: "India",
      //     userId: (existUserModel.result?.userId ?? '').toString());
      // if (res?.data['status'] == "success") {
      //   Navigator.of(navigatorKey.currentState!.context).pushReplacementNamed(AppRoutes.homeScreen);
      //   notifyListeners();
      //   setLoader(false);
      // } else {
      //   customPrint("statusCode ${res?.statusCode}");
      //   customPrint("statusMessage ${res?.statusMessage}");
      //   setLoader(false);
      // }
    } else {
      customPrint("${existUserModel.message}");
      snackBar(context: navigatorKey.currentState!.context, message: "${existUserModel.message}");
      setLoader(false);
    }
  }

  Future<void> createAccount({
    required String name,
    required String username,
    required String email,
    required String password,
    required String dob,
    required String social_auth_name,
    required String phone_no,
    required String cCode,
  }) async {
    setLoader(true);
    GetMeModel existUserModel = await ApiHelper.apiHelper.signUp(
      name: name,
      email: email,
      dob: dob,
      password: password,
      phone_no: phone_no,
      social_auth_name: social_auth_name,
      username: username,
      cCode: cCode,
    );
    customPrint("existUserModel.status======${existUserModel.status}");
    if (existUserModel.status == "success") {
      ShrHelper.shrHelper.setUserData(
          token: existUserModel.data?.token ?? '',
          user_name: existUserModel.data?.user?.name ?? '',
          email: existUserModel.data?.user?.email ?? '',
          user_id: (existUserModel.data?.user?.userId ?? '').toString());
      await ShrHelper.shrHelper.getUserData();
      navigatorKey.currentState!.context.read<ProfileProvider>().getProfile();
      setLoader(false);
      navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutes.homeScreen, (route) => false);
    } else {
      setLoader(false);
      snackBar(context: navigatorKey.currentState!.context, message: existUserModel.message ?? '');
    }
  }

  Future<void> createAccountOld(
      {required String name,
      required String username,
      required String email,
      required String password,
      required String dob,
      required String city,
      required String country,
      required String social_auth_name,
      required String phone_no,
      required String cCode}) async {
    setLoader(true);
    ExistUserOldModel existUserModel = await ApiHelper.apiHelper.signUpOld(
        name: name,
        email: email,
        city: city,
        country: country,
        dob: dob,
        password: password,
        phone_no: phone_no,
        social_auth_name: social_auth_name,
        username: username,
        cCode: cCode);
    customPrint("existUserModel.status======${existUserModel.status}");
    if (existUserModel.status == "success") {
      // ShrHelper.shrHelper.setUserData(
      //     token: existUserModel.result?.token ?? '',
      //     user_name: existUserModel.result?.user?.username ?? '',
      //     email: existUserModel.result?.user?.email ?? '',
      //     user_id: existUserModel.result?.user?.id ?? '');
      setLoader(false);
      Navigator.of(navigatorKey.currentState!.context).pushReplacementNamed(AppRoutes.signInScreen);
    } else {
      setLoader(false);
      // snackBar(context: navigatorKey.currentState!.context, message: existUserModel.message ?? '');
    }
  }

  setInitValue() {
    setLoader(false);
    // dateController = TextEditingController(text: "");
    countryName = "";
    pickedDate = null;
    stateName = "";
    countryCode = "+91";
    cityName = "";
    notifyListeners();
  }
}
