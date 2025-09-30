import '../../../../core/export/export.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  Widget build(BuildContext context) {
    Map map = ModalRoute.of(context)?.settings.arguments as Map;
    customPrint("$map");
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.homeScreen, (route) => false);
        return false;
      },
      child: Scaffold(
        appBar: drawerAppBar(
          context: context,
          title: 'Reports',
          onBack: () {
            Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.homeScreen, (route) => false);
          },
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: paddingH,
                children: [
                  Center(
                    child: ImageView(
                      path: AssetConstants.appLogo,
                      width: width(context, 0.45),
                      fit: BoxFit.cover,
                    ),
                  ),
                  h(53),
                  const ImageView(path: AssetConstants.body3),
                  h(63),
                  outfitText(
                      text: 'Congratulations !!!',
                      color: primaryColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      textAlign: TextAlign.center),
                  h(16),
                  outfitText(
                      text: 'Your report is successfully generated. Click on the section you wish to proceed',
                      fontWeight: FontWeight.w400,
                      color: grey9,
                      fontSize: 14,
                      textAlign: TextAlign.center),
                ],
              ),
            ),
            Padding(
              padding: paddingH,
              child: Row(
                children: [
                  Expanded(
                    child: customElevatedButton(
                      title: 'View Report',
                      onTap: () {
                        Navigator.of(context).pushNamed(AppRoutes.pdfScreen, arguments: map);
                      },
                    ),
                  ),
                  w(16),
                  if ((map['audio_url'] ?? "").isEmpty==false) Expanded(
                    child: customElevatedButton(
                      title: 'Sound Therapy',
                      color: secondaryColor,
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
                ],
              ),
            ),
            h(36)
          ],
        ),
      ),
    );
  }
}
