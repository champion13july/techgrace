import 'package:flutter/material.dart';
import 'package:jv_scan_new/core/constants/asset_constants.dart';
import 'package:jv_scan_new/core/widgets/image_view.dart';

Widget logoAppbar({required BuildContext context, VoidCallback? onTapBack}) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      IconButton(
        padding: EdgeInsets.zero,
        alignment: Alignment.centerRight,
        onPressed: onTapBack ??
            () {
              Navigator.of(context).pop();
            },
        icon: const ImageView(
          path: AssetConstants.arrowLeft,
          height: 28,
          width: 28,
          fit: BoxFit.cover,
        ),
      ),
      const Spacer(),
      const Padding(
        padding: EdgeInsets.only(top: 10, right: 10),
        child: ImageView(
          path: AssetConstants.appLogo,
          height: 39,
          fit: BoxFit.cover,
        ),
      ),
      const Spacer(),
    ],
  );
}
