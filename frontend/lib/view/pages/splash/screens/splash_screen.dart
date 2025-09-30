// ignore_for_file: must_be_immutable

import '../../../../core/export/export.dart';

class SplashScreen extends StatefulWidget {
  String version = "";
  SplashScreen({super.key, required this.version});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    getRoute();
  }

  Future<void> getRoute() async {
    Map map = await ShrHelper.shrHelper.getUserData();
    Future.delayed(
      const Duration(seconds: 3),
      () {
        if (map['token'] != null) {
          Navigator.of(context).pushReplacementNamed(AppRoutes.homeScreen);
        } else {
          Navigator.of(context).pushReplacementNamed(AppRoutes.introScreen);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backGround,
      body: Stack(
        children: [
          const ImageView(
            path: AssetConstants.splash,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ImageView(
                path: AssetConstants.appLogo,
                height: 67,
                fit: BoxFit.cover,
              ),
              constHeight10(),
              outfitText(
                  text: "Version : ${widget.version}",
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: textColor29),
            ],
          )),
        ],
      ),
    );
  }
}
