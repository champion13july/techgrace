import 'package:jv_scan_new/core/export/export.dart';

class DisclaimerPage extends StatefulWidget {
  const DisclaimerPage({super.key});

  @override
  State<DisclaimerPage> createState() => _DisclaimerPageState();
}

class _DisclaimerPageState extends State<DisclaimerPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: "Disclaimer for JVScan"),
      body: ListView(
        padding: paddingA,
        children: [
          outfitText(
            text:
                "The JVScan mobile application is intended for informational purposes only and does not provide medical advice, diagnosis, or treatment. Users should not rely on the information provided by this app as a substitute for professional medical advice or care.\n\nAlways seek the advice of your physician or another qualified health provider with any questions you may have regarding a medical condition.\n\nBy using this app, you acknowledge that no doctor-patient relationship is established between you and the developers of JVScan.\n\nThe content provided is based on general health information and should not be interpreted as specific medical guidance. While we strive to provide accurate and up-to-date information, we make no guarantees regarding the completeness or reliability of the content.\n\nUsers are encouraged to verify any information obtained from this app with a healthcare professional before making health-related decisions.\n\nFor emergencies or urgent medical issues, please contact your healthcare provider immediately. Use of this app is at your own risk, and we disclaim any liability for any adverse effects resulting from the use of the information provided herein.",
            color: textColor3B,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
