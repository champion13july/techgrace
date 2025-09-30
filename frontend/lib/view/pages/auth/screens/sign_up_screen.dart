// ignore_for_file: use_build_context_synchronously

import 'package:intl/intl.dart';
import 'package:jv_scan_new/core/export/vm_export.dart';
import 'package:jv_scan_new/core/model/exist_user__model.dart';

class SignUpScreen extends StatefulWidget {
  static String verify = "";

  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<AuthenticationProvider>().setInitValue();
    });
  }

  TextEditingController nameController = TextEditingController();

  // TextEditingController userNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => hideKeyboard(),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              h(18),
              const Center(
                child: ImageView(
                  path: AssetConstants.appLogo,
                  height: 39,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: ListView(
                  padding: paddingH,
                  children: [
                    h(31),
                    outfitText(
                        text: 'Create New Account',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: textColor3B,
                        textAlign: TextAlign.center),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        outfitText(
                            text: 'Already have an account',
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: grey9),
                        TextButton(
                            style: const ButtonStyle(
                                padding: MaterialStatePropertyAll(EdgeInsets.only(left: 5))),
                            onPressed: () {
                              Navigator.of(context).pushReplacementNamed(AppRoutes.signInScreen);
                            },
                            child: outfitText(
                                text: 'Sign In ?',
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: primaryColor))
                      ],
                    ),
                    constHeight20(),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          customTextFiled(
                            keyboardType: TextInputType.name,
                            validator: userNameValidation(),
                            textCapitalization: TextCapitalization.sentences,
                            controller: nameController,
                            hintText: 'Full Name',
                            prefixIcon: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageView(
                                  path: AssetConstants.user,
                                  height: 24,
                                  width: 24,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                          // customTextFiled(
                          //   keyboardType: TextInputType.name,
                          //   validator: userNameValidation(),
                          //   textCapitalization: TextCapitalization.sentences,
                          //   controller: userNameController,
                          //   hintText: 'User Name',
                          //   prefixIcon: const Column(
                          //     mainAxisAlignment: MainAxisAlignment.center,
                          //     children: [
                          //       ImageView(
                          //         path: AssetConstants.user,
                          //         height: 24,
                          //         width: 24,
                          //         fit: BoxFit.cover,
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          h(18),
                          customTextFiled(
                            keyboardType: TextInputType.emailAddress,
                            validator: emailValidator(),
                            controller: emailController,
                            hintText: 'Email',
                            prefixIcon: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageView(
                                  path: AssetConstants.sms,
                                  height: 24,
                                  width: 24,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                          h(18),
                          customPhoneNumberFiled(
                            onChangeCountry: (value) {
                              context.read<AuthenticationProvider>().setCountryCode(value.dialCode);
                            },
                            onChanged: (value) {
                              context.read<AuthenticationProvider>().setMobile(value);
                            },
                          ),
                          h(18),
                          customTextFiled(
                            onTap: () async {
                              hideKeyboard();
                              DateTime? selected = await showDatePicker(
                                context: context,
                                initialDate:
                                    context.read<AuthenticationProvider>().pickedDate ?? DateTime.now(),
                                firstDate: DateTime(DateTime.now().year - 100),
                                lastDate: DateTime(DateTime.now().year + 1),
                              );
                              context.read<AuthenticationProvider>().setDOB(selected);
                            },
                            keyboardType: TextInputType.none,
                            readOnly: true,
                            hintText: (context.read<AuthenticationProvider>().pickedDate != null)
                                ? DateFormat('yyyy-MM-dd').format(
                                    context.watch<AuthenticationProvider>().pickedDate ?? DateTime.now())
                                : 'YYYY/MM/DD',
                            hintTextColor:
                                (context.read<AuthenticationProvider>().pickedDate != null) ? black : null,
                            prefixIcon: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () async {
                                    DateTime? selected = await showDatePicker(
                                      context: context,
                                      initialDate:
                                          context.read<AuthenticationProvider>().pickedDate ?? DateTime.now(),
                                      firstDate: DateTime(DateTime.now().year - 100),
                                      lastDate: DateTime(DateTime.now().year + 1),
                                    );
                                    context.read<AuthenticationProvider>().setDOB(selected);
                                  },
                                  icon: const ImageView(
                                    path: AssetConstants.calendar,
                                    height: 24,
                                    width: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          h(18),
                          customTextFiled(
                            textCapitalization: TextCapitalization.sentences,
                            keyboardType: TextInputType.visiblePassword,
                            validator: passwordValidation(),
                            controller: passwordController,
                            hintText: 'Password',
                            prefixIcon: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageView(
                                  path: AssetConstants.lock,
                                  height: 24,
                                  width: 24,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                          h(18),
                          customTextFiled(
                            textCapitalization: TextCapitalization.sentences,
                            keyboardType: TextInputType.visiblePassword,
                            validator: passwordValidation(),
                            controller: confirmPasswordController,
                            hintText: 'Confirm Password',
                            prefixIcon: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageView(
                                  path: AssetConstants.lock,
                                  height: 24,
                                  width: 24,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    h(50),
                    (context.watch<AuthenticationProvider>().loader)
                        ? customLoader()
                        : Padding(
                            padding: padding41,
                            child: customElevatedButton(
                              title: 'Sign up',
                              onTap: () async {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthenticationProvider>().setLoader(true);
                                  if (passwordController.text == confirmPasswordController.text) {
                                    if (context.read<AuthenticationProvider>().pickedDate != null) {
                                      context.read<AuthenticationProvider>().setLoader(true);
                                      // Old
                                      // context.read<AuthenticationProvider>().createAccountOld(
                                      //       name: nameController.text,
                                      //       username: nameController.text,
                                      //       email: emailController.text,
                                      //       password: passwordController.text,
                                      //       dob: DateFormat("yyyy-MM-dd")
                                      //           .format(context.read<AuthenticationProvider>().pickedDate!),
                                      //       city: "India",
                                      //       country: "India",
                                      //       social_auth_name: "intelscan",
                                      //       phone_no: context.read<AuthenticationProvider>().mobileNumber,
                                      //       cCode: context.read<AuthenticationProvider>().countryCode,
                                      //     );

                                      // New
                                      ExistUserModel signUpModel = await ApiHelper.apiHelper.existUser(
                                          email: emailController.text,
                                          phoneNumber: context.read<AuthenticationProvider>().mobileNumber,
                                          countryCode: context.read<AuthenticationProvider>().countryCode);
                                      customPrint("signUpModel.result=====>>>${signUpModel.result}");
                                      customPrint("signUpModel  message : ${signUpModel.message}==");
                                      customPrint("signUpModel1 ${signUpModel.status}");

                                      if (signUpModel.message == "new User") {
                                        try {
                                          firebaseAuth.verifyPhoneNumber(
                                            phoneNumber:
                                                "${context.read<AuthenticationProvider>().countryCode} ${context.read<AuthenticationProvider>().mobileNumber}",
                                            verificationCompleted: (PhoneAuthCredential credential) {
                                              // await firebaseAuth.signInWithCredential(credential);
                                            },
                                            verificationFailed: (FirebaseAuthException error) {
                                              if (error.code == 'invalid-phone-number') {
                                                context.read<AuthenticationProvider>().setLoader(false);
                                                Fluttertoast.showToast(
                                                    msg: "The provided phone number is not valid.");
                                              } else {
                                                context.read<AuthenticationProvider>().setLoader(false);
                                                customPrint("===>>>>${error.message}");
                                                Fluttertoast.showToast(msg: "${error.message}");
                                              }
                                            },
                                            codeSent: (verificationId, forceResendingToken) {
                                              context.read<AuthenticationProvider>().setLoader(false);
                                              SignUpScreen.verify = verificationId;
                                              Navigator.of(context).pushNamed(
                                                AppRoutes.otpScreen,
                                                arguments: UserDataModel(
                                                    name: nameController.text,
                                                    email: emailController.text,
                                                    password: passwordController.text,
                                                    dob: DateFormat('yyyy-MM-dd').format(
                                                        context.read<AuthenticationProvider>().pickedDate ??
                                                            DateTime.now()),
                                                    phoneNo:
                                                        context.read<AuthenticationProvider>().mobileNumber,
                                                    countryCode:
                                                        context.read<AuthenticationProvider>().countryCode,
                                                    type: "create"),
                                              );
                                            },
                                            codeAutoRetrievalTimeout: (verificationId) {},
                                          );
                                        } catch (e) {
                                          context.read<AuthenticationProvider>().setLoader(false);
                                          customPrint("e.toString() ${e.toString()}");
                                          showToast(msg: e.toString());
                                        }
                                      } else {
                                        context.read<AuthenticationProvider>().setLoader(false);
                                        customPrint("value ${signUpModel.message}");
                                        showToast(msg: "${signUpModel.message}");
                                      }
                                    } else {
                                      context.read<AuthenticationProvider>().setLoader(false);
                                      showToast(msg: "Please Select Date");
                                    }
                                  } else {
                                    context.read<AuthenticationProvider>().setLoader(false);
                                    showToast(msg: "Password not match");
                                  }
                                }
                              },
                            ),
                          ),
                    h(36)
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
