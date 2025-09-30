import '../../../../core/export/export.dart';

class InitAudioScreen extends StatefulWidget {
  const InitAudioScreen({super.key});

  @override
  State<InitAudioScreen> createState() => _InitAudioScreenState();
}

class _InitAudioScreenState extends State<InitAudioScreen> {
  @override
  Widget build(BuildContext context) {
    String soundUrl = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            logoAppbar(context: context),
            h(56),
            const Center(child: ImageView(path: AssetConstants.music1, width: 250, fit: BoxFit.cover)),
            h(40),
            Padding(
              padding: paddingH,
              child: outfitText(
                  text: 'Your sound frequency prescription awaits you !!',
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
                      'Take the first step towards a healthier you by clicking the button below.\n\nYour sound frequency prescriptions await, and your healing journey with Jv-scan Health membership begins now.',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: grey9,
                  textAlign: TextAlign.center),
            ),
            constSpacer(),
            outfitText(
                text: 'Always use ear phones',
                color: primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center),
            constSpacer(),
            Padding(
              padding: padding41,
              child: customElevatedButton(
                title: 'Start Sound Therapy',
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.audioPlayerScreen, arguments: soundUrl);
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
