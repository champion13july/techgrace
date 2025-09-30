import '../../../../../core/export/export.dart';

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: paddingH,
          child: Column(
            children: [
              h(30),
              Center(
                child: ImageView(
                  path: AssetConstants.appLogo,
                  fit: BoxFit.fill,
                  height: sizer(context, 0.090),
                ),
              ),
              h(30),
              outfitText(
                  text: "WELCOME TO THE MEMBERS AREA",
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: primaryColor,
                  textAlign: TextAlign.center),
              h(sizer(context, 0.01)),
              Padding(
                padding: paddingA,
                child: outfitText(
                    text:
                        "Thank you for choosing JVScan Health as your partner in wellness. We're thrilled to have you as a member, and your health is our top priority. Whether you've selected our Bronze, Silver, Gold, or Diamond Health membership, we're committed to providing you with the best care, support, and services to help you achieve your health and wellness goals. Your journey to better health starts here, and we're here to support you every step of the way. Welcome to the JVScan Health family!",
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: primaryColor,
                    textAlign: TextAlign.center),
              ),
              const Spacer(),
              customElevatedButton(
                title: 'Start Sound Therapy',
                onTap: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.homeScreen, (route) => false);
                },
              ),
              h(36),
            ],
          ),
        ),
      ),
    );
  }
}
