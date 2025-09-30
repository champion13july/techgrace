// ignore_for_file: use_build_context_synchronously

import 'package:jv_scan_new/core/constants/snack_bar.dart';
import 'package:jv_scan_new/core/export/export.dart';
import 'package:jv_scan_new/core/model/my_report_model.dart';
import 'package:jv_scan_new/core/services/api_helper.dart';

class MyReportProvider extends ChangeNotifier {
  bool loader = false;
  String status = "";

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  List<Datum>? reportList = [];

  Future<void> getMyReport() async {
    status = "";
    reportList = [];
    setLoader(true);
    notifyListeners();
    var response = await ApiHelper.apiHelper.getMyReport();
    customPrint("response?.data['result']=====$response");
    customPrint("response?.statusCode======>>${response?.statusCode}");

    if (response?.statusCode == 200) {
      MyReportModel myReportModel = MyReportModel.fromJson(response?.data);
      reportList = myReportModel.data;
      customPrint("myReportModel.result?.length=============>>>>${myReportModel.data?.length}");
      setLoader(false);
      notifyListeners();
    } else {
      setLoader(false);
      customPrint("response?.data['result']=====${response?.data}");
      status = "${response?.data['result']}";
      snackBar(context: navigatorKey.currentState!.context, message: response?.data['result']);
      notifyListeners();
    }
  }
}
