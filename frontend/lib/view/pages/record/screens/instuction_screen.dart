import '../../../../../../core/export/export.dart';

class InstructionScreen extends StatefulWidget {
  const InstructionScreen({super.key});

  @override
  State<InstructionScreen> createState() => _InstructionScreenState();
}

class _InstructionScreenState extends State<InstructionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            logoAppbar(context: context),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  h(57),
                  const ImageView(path: AssetConstants.mobileRecord),
                  h(55),
                  Padding(
                    padding: padding41,
                    child: outfitText(
                        text: 'Instructions for recording a voice sample',
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center,
                        color: primaryColor),
                  ),
                  h(24),
                  Padding(
                    padding: paddingH,
                    child: outfitText(
                        text:
                            'Keep your mobile phone with the Mic facing you at about 2 feet away to record your voice samples. \n\n Select your preferred text to read a paragraph from  news paper, magazine or a novel. Try being in a quite environment in a Quiet room with no interfering background sounds, radio etc [playing in the background. We are also attaching a small text sample to read in the next screen.',
                        color: grey9,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w400,
                        fontSize: 16),
                  ),
                ],
              ),
            ),
            Padding(
              padding: padding41,
              child: customElevatedButton(
                title: 'Next',
                onTap: () async {
                  if (await Permission.microphone.isGranted) {
                    Navigator.of(context).pushNamed(AppRoutes.contentScreen);
                  } else {
                    await Permission.microphone.request();
                  }
                },
              ),
            ),
            h(36),
          ],
        ),
      ),
    );
  }
}
