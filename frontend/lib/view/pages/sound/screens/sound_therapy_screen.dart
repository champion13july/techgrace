import '../../../../core/export/export.dart';

class SoundTherapyScreen extends StatefulWidget {
  const SoundTherapyScreen({super.key});

  @override
  State<SoundTherapyScreen> createState() => _SoundTherapyScreenState();
}

class _SoundTherapyScreenState extends State<SoundTherapyScreen> {
  @override
  Widget build(BuildContext context) {
    String soundUrl = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            logoAppbar(context: context),
            h(56),
            const Center(child: ImageView(path: AssetConstants.music, width: 250, fit: BoxFit.cover)),
            h(40),
            Padding(
              padding: paddingH,
              child: outfitText(
                  text: 'Click to start you healing journey',
                  fontSize: 20,
                  color: primaryColor,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w600),
            ),
            h(16),
            Padding(
              padding: paddingH,
              child: outfitText(
                  text:
                      'The sound therapy and voice therapy techniques are delivered using tonal and rhythmic instruments and voice.\n\nDetect changes in your health through your voice. We provide full-body scan through one single voice sample. No blood tests or radiation tests are required.',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: grey9,
                  textAlign: TextAlign.center),
            ),
            constSpacer(),
            Padding(
              padding: paddingH,
              child: outfitText(
                  text: 'Always use ear phones',
                  color: primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  textAlign: TextAlign.center),
            ),
            constSpacer(),
            Padding(
              padding: padding41,
              child: customElevatedButton(
                title: 'Sound Therapy',
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.initAudioScreen, arguments: soundUrl);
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
