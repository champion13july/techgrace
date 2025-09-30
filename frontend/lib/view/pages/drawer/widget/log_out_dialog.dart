import '../../../../core/export/export.dart';

Dialog logOutDialog({required BuildContext context}) {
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
          outfitText(text: 'Log Out', fontWeight: FontWeight.w500, fontSize: 26, color: textColor29),
          h(12),
          outfitText(
              text: 'Are you Sure you want to log Out',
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
                  onTap: () {
                    context.read<HomeProvider>().setString();
                    ShrHelper.shrHelper.removeData().then((value) =>
                        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.splashScreen, (route) => false));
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
