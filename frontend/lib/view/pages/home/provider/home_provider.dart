import 'package:intl/intl.dart';
import 'package:jv_scan_new/core/export/vm_export.dart';
import 'package:jv_scan_new/core/model/last_report_detail_model.dart';

class HomeProvider extends ChangeNotifier {
  bool loader = false;
  String status = "";

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  LastReportDetailModel? lastReportDetailModel;

  Future<void> getLastReportDetail() async {
    status = "";
    notifyListeners();
    setLoader(true);
    lastReportDetailModel = await ApiHelper.apiHelper.getLastReportDetail();
    customPrint("lastReportDetailModel?.data========>>>>>>> ${lastReportDetailModel?.data}");
    if (lastReportDetailModel?.status == "success") {
      notifyListeners();
      setLoader(false);
    } else {
      customPrint("lastReportDetailModel?.status========>>>>>>> ${lastReportDetailModel?.status}");
      setLoader(true);
    }
    notifyListeners();
  }

  String name = "";
  String email = "";

  getData() async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    email = map['email'];
    name = map['name'];
    notifyListeners();
  }

  setString() {
    name = "";
    email = "";
    notifyListeners();
  }
}
