import '../export/export.dart';

showToast({required String msg}) {
  return Fluttertoast.showToast(
    msg: msg,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: primaryColor,
    textColor: white,
    fontSize: 16.0,
  );
}
