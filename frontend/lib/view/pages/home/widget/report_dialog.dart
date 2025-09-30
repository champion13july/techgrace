import 'package:jv_scan_new/view/pages/home/provider/home_provider.dart';

import '../../../../core/export/export.dart';

Dialog reportDialog({required BuildContext context}) {
  return Dialog(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          outfitText(
              text: 'Unable to Create Report',
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: primaryColor,
              textAlign: TextAlign.center),
          constHeight20(),
          outfitText(
              text:
                  "Your last report date is ${context.watch<HomeProvider>().lastReportDetailModel?.data?.lastReportDate} you can Create New Report After ${context.watch<HomeProvider>().lastReportDetailModel?.data?.nextReportDate}",
              textAlign: TextAlign.center,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: textColor29),
          constHeight20(),
          customElevatedButton(
            title: 'Close',
            onTap: () {
              Navigator.of(context).pop();
            },
          )
        ],
      ),
    ),
  );
}
