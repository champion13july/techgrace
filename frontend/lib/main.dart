// ignore_for_file: must_be_immutable

import 'package:country_code_picker/country_code_picker.dart';
import 'package:device_preview/device_preview.dart';
import 'package:jv_scan_new/core/export/export.dart';
import 'package:jv_scan_new/core/services/local_notification.dart';

import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await LocalNotificationHelper.initLocalNotification();
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => MyApp(
        version: packageInfo.version,
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  String version = "";

  MyApp({super.key, required this.version});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthenticationProvider>(create: (context) => AuthenticationProvider()),
        ChangeNotifierProvider<RecordProvider>(create: (context) => RecordProvider()),
        ChangeNotifierProvider<DrawerProvider>(create: (context) => DrawerProvider()),
        ChangeNotifierProvider<ProfileProvider>(create: (context) => ProfileProvider()),
        ChangeNotifierProvider<SubscriptionProvider>(create: (context) => SubscriptionProvider()),
        ChangeNotifierProvider<MyReportProvider>(create: (context) => MyReportProvider()),
        ChangeNotifierProvider<TicketProvider>(create: (context) => TicketProvider()),
        ChangeNotifierProvider<HomeProvider>(create: (context) => HomeProvider()),
        ChangeNotifierProvider<AudioProvider>(create: (context) => AudioProvider()),
      ],
      child: GestureDetector(
        onTap: () => hideKeyboard(),
        child: MaterialApp(
          localizationsDelegates: const [
            CountryLocalizations.delegate,
          ],
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: lightTheme(),
          initialRoute: AppRoutes.splashScreen,
          routes: AppRoutes.getRoute(widget.version),
        ),
      ),
    );
  }
}
