import 'package:jv_scan_new/view/pages/auth/screens/reset_password_page.dart';
import 'package:jv_scan_new/view/pages/drawer/screens/disclaimer_page.dart';

import '../export/route_export.dart';

class AppRoutes {
  static const String splashScreen = 'SplashScreen';
  static const String introScreen = 'IntroScreen';
  static const String signInScreen = 'SignInScreen';
  static const String signUpScreen = 'SignUpScreen';
  static const String forgotPasswordScreen = 'ForgotPasswordScreen';
  static const String otpScreen = 'OtpScreen';
  static const String homeScreen = 'HomeScreen';
  static const String instructionScreen = 'InstructionScreen';
  static const String contentScreen = 'ContentScreen';
  static const String recordScreen = 'RecordScreen';
  static const String saveScreen = 'SaveScreen';
  static const String profileScreen = 'ProfileScreen';
  static const String subscriptionScreen = 'SubscriptionScreen';
  static const String subscriptionDataPage = 'SubscriptionDataPage';
  static const String planScreen = 'PlanScreen';
  static const String myReportScreen = 'MyReportScreen';
  static const String helpScreen = 'HelpScreen';
  static const String addTicketScreen = 'AddTicketScreen';
  static const String reportScreen = 'ReportScreen';
  static const String pdfScreen = 'PdfScreen';
  static const String soundTherapyScreen = 'SoundTherapyScreen';
  static const String initAudioScreen = 'InitAudioScreen';
  static const String audioPlayerScreen = 'AudioPlayerScreen';
  static const String editProfileScreen = 'EditProfileScreen';
  static const String webViewScreen = 'WebViewScreen';
  static const String ticketScreen = 'TicketScreen';
  static const String successScreen = 'SuccessScreen';
  static const String notificationScreen = 'NotificationScreen';
  static const String resetPasswordPage = 'ResetPasswordPage';
  static const String disclaimerPage = 'DisclaimerPage';

  static getRoute(String version) {
    return {
      splashScreen: (context) => SplashScreen(version: version),
      introScreen: (context) => const IntroScreen(),
      signInScreen: (context) => const SignInScreen(),
      signUpScreen: (context) => const SignUpScreen(),
      forgotPasswordScreen: (context) => const ForgotPasswordScreen(),
      otpScreen: (context) => const OtpScreen(),
      homeScreen: (context) => const HomeScreen(),
      instructionScreen: (context) => const InstructionScreen(),
      contentScreen: (context) => const ContentScreen(),
      recordScreen: (context) => const RecordScreen(),
      saveScreen: (context) => const SaveScreen(),
      profileScreen: (context) => const ProfileScreen(),
      subscriptionScreen: (context) => const SubscriptionScreen(),
      subscriptionDataPage: (context) => const SubscriptionDataPage(),
      planScreen: (context) => const PlanScreen(),
      myReportScreen: (context) => const MyReportScreen(),
      helpScreen: (context) => const HelpScreen(),
      addTicketScreen: (context) => const AddTicketScreen(),
      reportScreen: (context) => const ReportScreen(),
      pdfScreen: (context) => const PdfScreen(),
      soundTherapyScreen: (context) => const SoundTherapyScreen(),
      initAudioScreen: (context) => const InitAudioScreen(),
      audioPlayerScreen: (context) => const AudioPlayerScreen(),
      editProfileScreen: (context) => const EditProfileScreen(),
      webViewScreen: (context) => const WebViewScreen(),
      ticketScreen: (context) => const TicketScreen(),
      successScreen: (context) => const SuccessScreen(),
      notificationScreen: (context) => const NotificationScreen(),
      resetPasswordPage: (context) => const ResetPasswordPage(),
      disclaimerPage: (context) => const DisclaimerPage(),
    };
  }
}
