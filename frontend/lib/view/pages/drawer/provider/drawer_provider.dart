import 'package:flutter/cupertino.dart';
import 'package:jv_scan_new/core/constants/constants.dart';
import 'package:jv_scan_new/core/model/common_model.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DrawerProvider extends ChangeNotifier {
  String title = "";
  bool loader = false;

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  setDrawerTitle(value) {
    title = value;
    notifyListeners();
  }

  List<WebViewPageModel> webList = [
    WebViewPageModel(title: 'About Us', url: aboutUs),
    WebViewPageModel(title: 'FAQs', url: faqs),
    WebViewPageModel(title: 'Privacy policy', url: privacyPolicy),
    WebViewPageModel(title: 'References', url: resource),
  ];
  int i = 0;
  WebViewController? webViewController;

  void initState() {
    setLoader(true);
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(webList[i].url));
    setLoader(false);
    notifyListeners();
  }

  void changeIndex(int index) {
    i = index;
    notifyListeners();
  }
}
