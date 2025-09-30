import 'package:jv_scan_new/view/pages/auth/screens/forgot_password_screen.dart';
import 'package:jv_scan_new/view/pages/auth/screens/sign_up_screen.dart';

import '../../../../core/export/export.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  FirebaseAuth auth = FirebaseAuth.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthenticationProvider>().setTimer();
      context.read<AuthenticationProvider>().setLoaderResend(false);
    });
  }

  @override
  Widget build(BuildContext context) {
    UserDataModel userDataModel = ModalRoute.of(context)?.settings.arguments as UserDataModel;
    FirebaseAuth firebaseAuth = FirebaseAuth.instance;
    customPrint("userDataModel${userDataModel.name}");
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            logoAppbar(context: context),
            Expanded(
              child: ListView(
                children: [
                  h(41),
                  Padding(
                    padding: padding41,
                    child: outfitText(
                        text: 'Enter your OTP here',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: textColor3B,
                        textAlign: TextAlign.center),
                  ),
                  h(56),
                  const Padding(
                    padding: padding41,
                    child: ImageView(path: AssetConstants.otp),
                  ),
                  h(37),
                  Padding(
                    padding: padding41,
                    child: outfitText(
                        text: 'Enter the OTP received as an SMS  on your mobile phone to continue',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: grey9,
                        textAlign: TextAlign.center),
                  ),
                  h(56),
                  Padding(
                    padding: paddingH,
                    child: otpField(
                      context: context,
                      length: 6,
                      onCompleted: (otp) {
                        context.read<AuthenticationProvider>().setOtp(otp);
                      },
                    ),
                  ),
                  h(55),
                  Padding(
                    padding: padding41,
                    child: outfitText(
                        text:
                            '00 : ${(context.watch<AuthenticationProvider>().secondsRemaining == 0) ? '00' : context.watch<AuthenticationProvider>().secondsRemaining}',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: grey9,
                        textAlign: TextAlign.center),
                  ),
                  context.watch<AuthenticationProvider>().loaderResend
                      ? Padding(
                          padding: const EdgeInsets.only(top: 20),
                          child: customLoader(),
                        )
                      : Padding(
                          padding: padding41,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              outfitText(
                                  text: 'Don’t receive the OTP ?  ',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: grey9),
                              TextButton(
                                style: const ButtonStyle(
                                    padding: MaterialStatePropertyAll(EdgeInsets.only(left: 5))),
                                onPressed: () {
                                  customPrint("${userDataModel.countryCode}${userDataModel.phoneNo}");
                                  context.read<AuthenticationProvider>().setLoaderResend(true);
                                  firebaseAuth.verifyPhoneNumber(
                                    phoneNumber: "${userDataModel.countryCode}${userDataModel.phoneNo}",
                                    verificationCompleted: (PhoneAuthCredential credential) async {
                                      // await firebaseAuth.signInWithCredential(credential);
                                    },
                                    verificationFailed: (FirebaseAuthException error) {
                                      if (error.code == 'invalid-phone-number') {
                                        context.read<AuthenticationProvider>().setLoaderResend(false);
                                        Fluttertoast.showToast(
                                            msg: "The provided phone number is not valid.");
                                      } else {
                                        context.read<AuthenticationProvider>().setLoaderResend(false);
                                        Fluttertoast.showToast(msg: "${error.message}");
                                      }
                                    },
                                    codeSent: (verificationId, forceResendingToken) {
                                      if (userDataModel.type == "create") {
                                        SignUpScreen.verify = verificationId;
                                      } else {
                                        ForgotPasswordScreen.verify = verificationId;
                                      }
                                      context.read<AuthenticationProvider>().setLoaderResend(false);
                                      Fluttertoast.showToast(
                                          msg: "otp has been Re-send to your phone number");
                                    },
                                    codeAutoRetrievalTimeout: (verificationId) {
                                      context.read<AuthenticationProvider>().setLoaderResend(false);
                                    },
                                  );
                                },
                                child: outfitText(
                                  text: 'Resend OTP',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: primaryColor,
                                ),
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
                      title: 'Verify OTP',
                      onTap: () async {
                        if (context.read<AuthenticationProvider>().otp.isNotEmpty) {
                          context.read<AuthenticationProvider>().setLoader(true);
                          if (userDataModel.type == "create") {
                            try {
                              PhoneAuthCredential credential = PhoneAuthProvider.credential(
                                  verificationId: SignUpScreen.verify,
                                  smsCode: context.read<AuthenticationProvider>().otp);
                              await auth.signInWithCredential(credential).then((value) async {
                                customPrint(
                                    "value==========>>> $value || ${value.user} || ${value.user?.phoneNumber}");
                                if (value.user != null) {
                                  context.read<AuthenticationProvider>().createAccount(
                                        name: userDataModel.name,
                                        username: userDataModel.name,
                                        email: userDataModel.email,
                                        password: userDataModel.password,
                                        dob: userDataModel.dob,
                                        social_auth_name: userDataModel.name,
                                        phone_no: userDataModel.phoneNo,
                                        cCode: userDataModel.countryCode,
                                      );
                                } else {
                                  context.read<AuthenticationProvider>().setLoader(false);
                                }
                              });
                            } on FirebaseAuthException catch (e) {
                              customPrint("Error : verify 1 ==>> $e");
                              context.read<AuthenticationProvider>().setLoader(false);
                              showToast(msg: "${e.message}");
                            } catch (e) {
                              context.read<AuthenticationProvider>().setLoader(false);
                              showToast(msg: e.toString());
                              customPrint("value======1===>>>>>>>${e}");
                            }
                          } else {
                            try {
                              PhoneAuthCredential credential = PhoneAuthProvider.credential(
                                  verificationId: ForgotPasswordScreen.verify,
                                  smsCode: context.read<AuthenticationProvider>().otp);
                              await auth.signInWithCredential(credential).then((value) async {
                                customPrint(
                                    "value==========>>> $value || ${value.user} || ${value.user?.phoneNumber}");
                                if (value.user != null) {
                                  customPrint(userDataModel.name);
                                  context.read<AuthenticationProvider>().setLoader(false);
                                  Navigator.of(navigatorKey.currentState!.context)
                                      .pushNamed(AppRoutes.resetPasswordPage, arguments: userDataModel.name);
                                } else {
                                  context.read<AuthenticationProvider>().setLoader(false);
                                }
                              });
                            } on FirebaseAuthException catch (e) {
                              customPrint("Error : verify 2 ==>> $e");
                              context.read<AuthenticationProvider>().setLoader(false);
                              showToast(msg: "${e.message}");
                            } catch (e) {
                              context.read<AuthenticationProvider>().setLoader(false);
                              showToast(msg: e.toString());
                              customPrint("value=====2====>>>>>>>${e}");
                            }
                          }
                        } else {
                          context.read<AuthenticationProvider>().setLoader(false);
                        }
                      },
                    ),
                  ),
            h(36)
          ],
        ),
      ),
    );
  }
}
