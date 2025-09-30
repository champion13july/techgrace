import '../../../../../core/export/export.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Notification'),
      body: SafeArea(
        child: Center(
          child:
              outfitText(text: "Coming soon", color: textColor29, fontWeight: FontWeight.w500, fontSize: 20),
        ),
      ),
    );
  }
}
