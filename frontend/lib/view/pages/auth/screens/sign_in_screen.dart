import '../../../../core/export/export.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => hideKeyboard(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Column(
            children: [
              h(31),
              const Center(
                child: ImageView(
                  path: AssetConstants.appLogo,
                  height: 52,
                  fit: BoxFit.cover,
                ),
              ),
              h(37),
              outfitText(
                  text: 'Let’s Start',
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: textColor3B,
                  textAlign: TextAlign.center),
              h(38),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: paddingH,
                    children: [
                      // customTextFiled(
                      //   controller: emailController,
                      //   hintText: 'Enter UserName/Email',
                      //   prefixIcon: const Column(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     children: [
                      //       ImageView(
                      //         path: AssetConstants.sms,
                      //         height: 24,
                      //         width: 24,
                      //         fit: BoxFit.cover,
                      //       ),
                      //     ],
                      //   ),
                      //   validator: emailValidator(),
                      // ),
                      customPhoneNumberFiled(
                        onChangeCountry: (value) {
                          customPrint("${value.dialCode}");
                          context.read<AuthenticationProvider>().setForgetCountryCode(value.dialCode);
                        },
                        onChanged: (value) {
                          customPrint(value);
                          context.read<AuthenticationProvider>().setSignInMobile(value);
                        },
                      ),
                      h(18),
                      customTextFiled(
                        validator: passwordValidation(),
                        controller: passwordController,
                        hintText: 'Enter Password',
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
                      constHeight10(),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          style: const ButtonStyle(
                              padding: MaterialStatePropertyAll(EdgeInsets.zero), alignment: Alignment.centerRight),
                          onPressed: () {
                            Navigator.of(context).pushNamed(AppRoutes.forgotPasswordScreen);
                          },
                          child: outfitText(
                              text: 'Forgot Password?',
                              color: errorColor,
                              textAlign: TextAlign.right,
                              fontSize: 14,
                              fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  outfitText(
                      text: 'Don’t have a any account ', fontSize: 14, fontWeight: FontWeight.w500, color: grey9),
                  TextButton(
                    style: const ButtonStyle(
                      padding: MaterialStatePropertyAll(
                        EdgeInsets.only(left: 5),
                      ),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed(AppRoutes.signUpScreen);
                    },
                    child:
                        outfitText(text: 'Sign Up ?', fontSize: 14, fontWeight: FontWeight.w500, color: primaryColor),
                  ),
                ],
              ),
              h(32),
              (context.watch<AuthenticationProvider>().loader)
                  ? customLoader()
                  : Padding(
                      padding: padding41,
                      child: customElevatedButton(
                        title: 'Sign In',
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            // Old
                            // context.read<AuthenticationProvider>().loginOld(
                            //       password: passwordController.text,
                            //       userNameEmail: emailController.text,
                            //     );

                            // New
                            context.read<AuthenticationProvider>().setLoader(true);
                            if (context.read<AuthenticationProvider>().signInMobileNumber != "") {
                              context.read<AuthenticationProvider>().login(
                                  password: passwordController.text,
                                  phone_no: context.read<AuthenticationProvider>().signInMobileNumber,
                                  cCode: context.read<AuthenticationProvider>().signInCountryCode);
                            } else {
                              showToast(msg: 'Please Enter MobileNumber');
                              context.read<AuthenticationProvider>().setLoader(false);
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
      ),
    );
  }
}
