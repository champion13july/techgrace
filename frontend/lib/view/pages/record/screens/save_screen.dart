import '../../../../../../core/export/export.dart';

class SaveScreen extends StatefulWidget {
  const SaveScreen({super.key});

  @override
  State<SaveScreen> createState() => _SaveScreenState();
}

class _SaveScreenState extends State<SaveScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      String fileId = ModalRoute.of(context)?.settings.arguments as String;
      context.read<RecordProvider>().getReport(fileId: fileId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // logoAppbar(
            //   context: context,
            // ),
            Expanded(
              child: ListView(
                padding: paddingH,
                children: [
                  h(56),
                  outfitText(
                      text: 'Please wait while the AI engine is processing your voice sample',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                      textAlign: TextAlign.center),
                  h(93),
                  const ImageView(
                    path: AssetConstants.mick,
                  ),
                  h(72),
                  outfitText(
                      text:
                          'Please be Patient while our AI Engine is processing your voice sample to generate your report with recommendations and treatment options',
                      color: grey9,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      textAlign: TextAlign.center),
                  h(71),
                ],
              ),
            ),
            const CircularProgressIndicator(
              color: primaryColor,
              backgroundColor: secondaryColor,
            ),
            h(36)
          ],
        ),
      ),
    );
  }
}
