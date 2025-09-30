import 'package:jv_scan_new/core/export/vm_export.dart';
import 'package:jv_scan_new/core/model/get_me_model.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    String userId = ModalRoute.of(context)?.settings.arguments as String;
    return GestureDetector(
      onTap: () => hideKeyboard(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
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
                              text: 'Enter your New Password below',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: grey9,
                              textAlign: TextAlign.center),
                          h(42),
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
                          if (passwordController.text == confirmPasswordController.text) {
                            context.read<AuthenticationProvider>().setLoader(true);
                            GetMeModel existUserModel = await ApiHelper.apiHelper
                                .resetPassword(id: userId, password: passwordController.text);
                            if (existUserModel.status == "success") {
                              showToast(msg: existUserModel.message ?? '');
                              context.read<AuthenticationProvider>().setLoader(false);
                              Navigator.of(context)
                                  .pushNamedAndRemoveUntil(AppRoutes.signInScreen, (route) => false);
                            } else {
                              showToast(msg: existUserModel.message ?? '');
                              context.read<AuthenticationProvider>().setLoader(false);
                            }
                          } else {
                            showToast(msg: 'Password Not Match');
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
