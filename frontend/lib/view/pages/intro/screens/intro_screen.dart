import '../../../../core/export/export.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: paddingH,
          child: Center(
            child: Column(
              children: [
                h(32),
                const ImageView(
                  path: AssetConstants.appLogo,
                  height: 48,
                  fit: BoxFit.cover,
                ),
                constSpacer(),
                const ImageView(
                  path: AssetConstants.intro,
                ),
                constSpacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    children: [
                      outfitText(
                          text: 'To Record a voice Sample',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: primaryColor,
                          textAlign: TextAlign.center),
                      h(18),
                      outfitText(
                          text:
                              'Welcome to the world’s first artificial intelligence based Mental Health Diagnosis using voice analysis',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: grey9,
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),
                constSpacer(),
                Row(
                  children: [
                    Expanded(
                      child: customElevatedButton(
                        title: 'Sign Up',
                        onTap: () {
                          Navigator.of(context).pushNamed(AppRoutes.signUpScreen);
                        },
                      ),
                    ),
                    w(16),
                    Expanded(
                      child: customElevatedButton(
                        title: 'Sign In',
                        onTap: () {
                          Navigator.of(context).pushNamed(AppRoutes.signInScreen);
                        },
                        color: secondaryColor,
                      ),
                    ),
                  ],
                ),
                h(36),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
