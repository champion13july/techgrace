import 'package:jv_scan_new/core/model/exist_user__model.dart';

import '../../../../core/export/export.dart';
import '../../../../core/services/api_helper.dart';

class ForgotPasswordScreen extends StatefulWidget {
  static String verify = "";
  static String userId = "";

  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => hideKeyboard(),
      child: Scaffold(
        // resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Column(
            children: [
              logoAppbar(context: context),
              Expanded(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    h(41),
                    outfitText(
                        text: 'Reset Password',
                        color: textColor3B,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center),
                    h(56),
                    const ImageView(
                      path: AssetConstants.lockFill,
                    ),
                    h(51),
                    Padding(
                      padding: paddingH,
                      child: Column(
                        children: [
                          outfitText(
                              text: 'Enter your Phone number below to reset the password',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: grey9,
                              textAlign: TextAlign.center),
                          h(42),
                          customPhoneNumberFiled(
                            onChangeCountry: (value) {
                              customPrint("${value.dialCode}");
                              context.read<AuthenticationProvider>().setForgetCountryCode(value.dialCode);
                            },
                            onChanged: (value) {
                              customPrint(value);
                              context.read<AuthenticationProvider>().setForgetMobile(value);
                            },
                          ),
                        ],
                      ),
                    ),
                    constBottom(),
                  ],
                ),
              ),
              (context.watch<AuthenticationProvider>().loader)
                  ? customLoader()
                  : Padding(
                      padding: padding41,
                      child: customElevatedButton(
                        title: 'Reset',
                        onTap: () async {
                          try {
                            context.read<AuthenticationProvider>().setLoader(true);
                            ExistUserModel signUpModel = await ApiHelper.apiHelper.existUser(
                                isForget: true,
                                email: '',
                                phoneNumber: context.read<AuthenticationProvider>().forgetMobileNumber,
                                countryCode: context.read<AuthenticationProvider>().forgetCountryCode);
                            customPrint(
                                "existUserModel.result?.user?.id==========>${signUpModel.result?.userId}");
                            if (signUpModel.message != 'new User') {
                              context.read<AuthenticationProvider>().setLoader(true);
                              firebaseAuth.verifyPhoneNumber(
                                phoneNumber:
                                    "${context.read<AuthenticationProvider>().forgetCountryCode} ${context.read<AuthenticationProvider>().forgetMobileNumber}",
                                verificationCompleted: (PhoneAuthCredential credential) async {
                                  await firebaseAuth.signInWithCredential(credential);
                                },
                                verificationFailed: (FirebaseAuthException error) {
                                  if (error.code == 'invalid-phone-number') {
                                    context.read<AuthenticationProvider>().setLoader(false);
                                    Fluttertoast.showToast(msg: "The provided phone number is not valid.");
                                  } else {
                                    context.read<AuthenticationProvider>().setLoader(false);
                                    Fluttertoast.showToast(msg: "${error.message}");
                                  }
                                },
                                codeSent: (verificationId, forceResendingToken) {
                                  ForgotPasswordScreen.verify = verificationId;
                                  context.read<AuthenticationProvider>().setLoader(false);
                                  Navigator.of(context).pushNamed(AppRoutes.otpScreen,
                                      arguments: UserDataModel(
                                          name: "${signUpModel.result?.userId}",
                                          email: '',
                                          password: '',
                                          dob: '',
                                          phoneNo: context.read<AuthenticationProvider>().forgetMobileNumber,
                                          countryCode:
                                              context.read<AuthenticationProvider>().forgetCountryCode,
                                          type: "forgot"));
                                },
                                codeAutoRetrievalTimeout: (verificationId) {
                                  context.read<AuthenticationProvider>().setLoader(false);
                                },
                              );
                            } else {
                              showToast(msg: 'User Not Found With This Number');
                              context.read<AuthenticationProvider>().setLoader(false);
                            }
                          } catch (e) {
                            context.read<AuthenticationProvider>().setLoader(false);
                            showToast(msg: "Something Went Wrong");
                          }
                        },
                      ),
                    ),
              h(36)
            ],
          ),
        ),
      ),
    );
  }
}
