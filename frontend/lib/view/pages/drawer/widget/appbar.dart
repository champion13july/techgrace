import 'package:jv_scan_new/core/export/export.dart';

AppBar drawerAppBar({required BuildContext context, required String title, VoidCallback? onBack}) {
  return AppBar(
    surfaceTintColor: backGround,
    backgroundColor: backGround,
    leading: IconButton(
        onPressed: onBack ??
            () {
              Navigator.of(context).pop();
            },
        icon: const Icon(
          Icons.arrow_back_sharp,
          color: black,
        )),
    title: outfitText(text: title, color: textColor29, fontWeight: FontWeight.w500, fontSize: 20),
  );
}
