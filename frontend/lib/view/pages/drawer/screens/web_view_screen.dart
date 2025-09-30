import '../../../../core/export/export.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DrawerProvider>().initState();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(
          context: context,
          title: context.watch<DrawerProvider>().webList[context.watch<DrawerProvider>().i].title),
      body: SafeArea(
        child: (context.read<DrawerProvider>().loader)
            ? customLoader()
            : WebViewWidget(controller: context.watch<DrawerProvider>().webViewController!),
      ),
    );
  }
}
