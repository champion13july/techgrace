import 'package:intl/intl.dart';
import 'package:jv_scan_new/core/model/get_me_model.dart';

import '../../../../core/export/export.dart';

Dialog subDataDialog(Subscription? e, context) {
  return Dialog(
      child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xffF5E7FF),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(30),
            topLeft: Radius.circular(30),
          ),
        ),
        child: const Column(
          children: [
            ImageView(path: AssetConstants.appLogo, height: 60),
          ],
        ),
      ),
      Container(
        padding: const EdgeInsets.only(bottom: 26, right: 26, left: 26, top: 12),
        child: Column(
          children: [
            customTitleNew(
              value: DateFormat("dd/MM/yyyy").add_jm().format(e?.createdAt ?? DateTime.now()),
              title: "Purchase Date",
            ),
            const Divider(color: primaryColor, endIndent: 30, indent: 30),
            customTitleNew(
              value: DateFormat("dd/MM/yyyy").add_jm().format(e?.expiryDate ?? DateTime.now()),
              title: "Expire Date",
            ),
            h(16),
            outfitText(
              text:
                  "You can activate a new membership after ${DateFormat("dd/MM/yyyy").add_jm().format(e?.expiryDate ?? DateTime.now())}",
              color: Colors.grey.shade700,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
            ),
            h(20),
            customElevatedButton(
              title: "Close",
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      )
    ],
  ));
}

Widget customTitleNew({required String title, required String value, String? title2}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10, top: 12),
    child: Column(
      children: [
        customTitleRow(title: title),
        (title2 != null) ? h(7) : h(10),
        if (title2 != null)
          Column(
            children: [
              outfitText(
                  text: title2,
                  textAlign: TextAlign.center,
                  color: primaryColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16),
              h(10),
            ],
          ),
        outfitText(
            text: value,
            textAlign: TextAlign.center,
            color: primaryColor,
            fontWeight: FontWeight.w400,
            fontSize: 16),
      ],
    ),
  );
}

customTitleRow({required String title}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const Icon(Icons.circle, size: 10, color: primaryColor),
      w(10),
      outfitText(
          text: title,
          textAlign: TextAlign.center,
          color: primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 19),
      w(10),
      const Icon(Icons.circle, size: 10, color: primaryColor),
    ],
  );
}
