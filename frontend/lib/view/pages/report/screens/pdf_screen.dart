import '../../../../core/export/export.dart';

class PdfScreen extends StatefulWidget {
  const PdfScreen({super.key});

  @override
  State<PdfScreen> createState() => _PdfScreenState();
}

class _PdfScreenState extends State<PdfScreen> {
  @override
  Widget build(BuildContext context) {
    Map map = ModalRoute.of(context)?.settings.arguments as Map;
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Reports'),
      body: SafeArea(
        child: Stack(
          children: [
            SfPdfViewer.network('${map['pdf_url']}'),
            if (context.watch<ProfileProvider>().getSubscription?.status != showData)
              Column(
                children: [
                  const Spacer(),
                  Padding(
                    padding: padding41,
                    child: customElevatedButton(
                      title: 'Activate your Subscription',
                      onTap: () {
                        Navigator.of(context).pushNamed(AppRoutes.subscriptionScreen);
                      },
                    ),
                  ),
                  h(36)
                ],
              )
            else if ((map['audio_url'] ?? '').isEmpty == false)
              Column(
                children: [
                  const Spacer(),
                  Padding(
                    padding: padding41,
                    child: customElevatedButton(
                      title: 'Sound Therapy',
                      onTap: () {
                        if (map['audio_url'].isEmpty) {
                          showToast(msg: 'Audio Url Not Found');
                        } else {
                          Navigator.of(context)
                              .pushNamed(AppRoutes.soundTherapyScreen, arguments: '${map['audio_url']}');
                        }
                      },
                    ),
                  ),
                  h(36)
                ],
              )
          ],
        ),
      ),
    );
  }
}
