import '../../../../core/export/export.dart';

Dialog showSubscriptionDialog({required BuildContext context}) {
  return Dialog(
    surfaceTintColor: backGround,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ImageView(path: AssetConstants.appLogo, height: 70),
          constHeight20(),
          outfitText(
              text: "Subscribe Here",
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: primaryColor,
              textAlign: TextAlign.center),
          constHeight20(),
          outfitText(
              text:
                  'Activate your subscriptions for different plans of voice analysis Reports and Sound therapy.',
              color: grey9,
              fontWeight: FontWeight.w600,
              fontSize: 14,
              textAlign: TextAlign.center),
          constHeight20(),
          customElevatedButton(
            title: 'UnlockPlan',
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).pushNamed(AppRoutes.subscriptionScreen);
            },
          ),
          constHeight10(),
          customElevatedButton(
            color: secondaryColor,
            title: 'Cancel',
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    ),
  );
}
