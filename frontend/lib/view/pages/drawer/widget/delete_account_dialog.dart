// ignore_for_file: use_build_context_synchronously

import 'package:jv_scan_new/core/export/vm_export.dart';

Dialog deleteAccountDialog({required BuildContext context}) {
  return Dialog(
    insetPadding: paddingH,
    child: Container(
      decoration: ShapeDecoration(
        color: white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 29),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          outfitText(text: 'Delete Account', fontWeight: FontWeight.w500, fontSize: 26, color: textColor29),
          h(12),
          outfitText(
              text: 'Are you Sure you want to delete this account',
              fontWeight: FontWeight.w400,
              fontSize: 18,
              color: grey9,
              textAlign: TextAlign.center),
          h(23),
          Row(
            children: [
              Expanded(
                child: customElevatedButton(
                  title: 'Proceed',
                  onTap: () async {
                    var response = await ApiHelper.apiHelper.deleteUserAccount();
                    if (response?.data['status'] == "success") {
                      showToast(msg: response?.data["message"]);
                      context.read<HomeProvider>().setString();
                      ShrHelper.shrHelper.removeData().then((value) => Navigator.pushNamedAndRemoveUntil(
                          context, AppRoutes.splashScreen, (route) => false));
                    }
                  },
                ),
              ),
              w(14),
              Expanded(
                child: customElevatedButton(
                  title: 'Cancel',
                  color: secondaryColor,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}
