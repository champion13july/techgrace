// ignore_for_file: use_build_context_synchronously
import 'package:intl/intl.dart';
import 'package:jv_scan_new/core/services/notification_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/export/export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    NotificationHelper.initNotification();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      checkForDisclaimer();
      // context.read<SubscriptionProvider>().getMyPlan();
      context.read<HomeProvider>().getLastReportDetail();
      context.read<ProfileProvider>().getProfile();
    });
  }

  var scaffoldKey = GlobalKey<ScaffoldState>();

  checkForDisclaimer() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    bool isViewDisclaimer = sharedPreferences.getBool("is_view_disclaimer") ?? false;
    if (isViewDisclaimer == false) {
      Navigator.pushNamed(context, AppRoutes.disclaimerPage).then(
        (value) {
          sharedPreferences.setBool("is_view_disclaimer", true);
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: drawer(
          context: context,
          email: context.watch<ProfileProvider>().getEmail,
          name: context.watch<ProfileProvider>().getUsername),
      backgroundColor: backGround,
      appBar: AppBar(
        surfaceTintColor: backGround,
        backgroundColor: backGround,
        leading: IconButton(
          onPressed: () {
            context.read<DrawerProvider>().setDrawerTitle('');
            scaffoldKey.currentState?.openDrawer();
          },
          icon: const ImageView(
            path: AssetConstants.menu,
          ),
        ),
        title: ImageView(
          path: AssetConstants.appLogo,
          width: sizer(context, 0.125),
          fit: BoxFit.cover,
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: paddingH,
                  children: [
                    h(42),
                    outfitText(
                        text: 'Record Your Voice',
                        fontSize: 20,
                        color: textColor3B,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center),
                    h(8),
                    outfitText(
                        text: 'Full Body Scan',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: grey9,
                        textAlign: TextAlign.center),
                    h(42),
                    ImageView(
                      path: AssetConstants.body,
                      height: sizer(context, 0.15),
                    ),
                    h(50),
                    outfitText(
                        text: 'Detect changes in your Mental Health towards early disease',
                        color: primaryColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        textAlign: TextAlign.center),
                    h(26),
                    Padding(
                      padding: paddingH,
                      child: outfitText(
                          text: "Record your voice to unlock various reports through a single voice sample",
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w400,
                          color: grey9,
                          fontSize: 16),
                    ),
                    h(26),
                    Padding(
                      padding: paddingH,
                      child: outfitText(
                          text:
                              "Keep Track of your Health issues by Identifying Bio - markers of Stress & III Health and stay ahead in your Health.",
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.w400,
                          color: grey9,
                          fontSize: 16),
                    ),
                    constHeight20()
                  ],
                ),
              ),
              Padding(
                padding: padding41,
                child: customElevatedButton(
                  title: 'Next',
                  onTap: () async {
                    // Navigator.of(context).pushNamed(AppRoutes.instructionScreen);
                    // return;
                    if (!await Permission.microphone.isGranted) {
                      await Permission.microphone.request();
                    }
                    // context.read<SubscriptionProvider>().getMyPlan();
                    context.read<ProfileProvider>().getProfile();
                    context.read<HomeProvider>().getLastReportDetail();
                    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
                    if (await Permission.microphone.isGranted) {
                      if (map['email'] == "testjv@gmail.com") {
                        Navigator.of(context).pushNamed(AppRoutes.instructionScreen);
                        return;
                      }
                    } else {
                      await Permission.microphone.request().then((value) async {
                        if (map['email'] == "testjv@gmail.com") {
                          Navigator.of(context).pushNamed(AppRoutes.instructionScreen);
                          return;
                        }
                      });
                    }
                    // userFreeReport
                    if (context.read<ProfileProvider>().getUserDataModel?.data?.user?.usedFreeReport ==
                        false) {
                      Navigator.of(context).pushNamed(AppRoutes.instructionScreen);
                      return;
                    }

                    customPrint(
                        "context.read<ProfileProvider>().getSubscription?.status ${context.read<ProfileProvider>().getSubscription?.status}");
                    // status !=active
                    if (context.read<ProfileProvider>().getSubscription?.status != showData) {
                      showDialog(
                        context: context,
                        builder: (context) => showSubscriptionDialog(context: context),
                      );
                      return;
                    }
                    if (context.read<HomeProvider>().lastReportDetailModel?.data != null) {
                      final currentDate = DateTime.now();
                      final nextReportDateStr =
                          context.read<HomeProvider>().lastReportDetailModel?.data?.nextReportDate ??
                              DateTime.now().toString();
                      final nextReportDate = DateFormat('dd-MM-yyyy').parse(nextReportDateStr);

                      if (currentDate.isAfter(nextReportDate) ||
                          currentDate.isAtSameMomentAs(nextReportDate)) {
                        Navigator.of(context).pushNamed(AppRoutes.instructionScreen);
                        return;
                      } else {
                        showDialog(
                          context: context,
                          builder: (context) => reportDialog(context: context),
                        );
                        return;
                      }
                    } else {
                      showToast(msg: "something went wrong.please try again later");
                    }
                  },
                ),
              ),
              h(36)
            ],
          ),
        ),
      ),
    );
  }
}
