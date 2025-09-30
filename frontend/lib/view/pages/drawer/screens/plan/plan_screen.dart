import 'package:intl/intl.dart';

import '../../../../../core/export/export.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProfileProvider>().getProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'My Plans'),
      body: SafeArea(child: _buildUi()),
    );
  }

  Widget _buildUi() {
    if (context.read<ProfileProvider>().loader) {
      return customLoader();
    } else if (context.watch<ProfileProvider>().getSubscription?.status == showData) {
      var planDetails = context.watch<ProfileProvider>().getSubscription?.plan;
      var subscription = context.watch<ProfileProvider>().getSubscription;

      return ListView(
        padding: paddingH,
        children: [
          const Center(
            child: ImageView(
              path: AssetConstants.appLogo,
              height: 38,
              fit: BoxFit.cover,
            ),
          ),
          h(24),
          outfitText(
              text: 'My Plan',
              textAlign: TextAlign.center,
              color: textColor29,
              fontWeight: FontWeight.w500,
              fontSize: 20),
          h(12),
          outfitText(
              text:
                  'You can activate a new membership after ${subscription?.expiryDate == null ? "" : DateFormat("MM/dd/yy 'at' hh:mm a").format(subscription?.expiryDate ?? DateTime.now())}',
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w400,
              color: grey9,
              fontSize: 14),
          h(33),
          outfitText(
              text:
                  '${planDetails?.title?.characters.first.toUpperCase()}${planDetails?.title?.substring(1)} Health Membership',
              fontWeight: FontWeight.w500,
              fontSize: 24,
              color: primaryColor,
              textAlign: TextAlign.center),
          h(30),
          Center(
            child: ImageView(
              path: (planDetails?.planKey == "bronze")
                  ? AssetConstants.bronze
                  : (planDetails?.planKey == "silver")
                      ? AssetConstants.silver
                      : (planDetails?.planKey == "gold")
                          ? AssetConstants.silver2
                          : AssetConstants.diamond,
              height: 108,
              fit: BoxFit.cover,
            ),
          ),
          h(31),
          paddingText(text: 'Jv - scan usage'),
          h(6),
          arrowRow(
              text: "${planDetails?.usage}"),
          h(18),
          paddingText(text: 'Sound Therapy'),
          h(6),
          arrowRow(
              text:
                  '${planDetails?.details?.soundPrescriptions}'),
          h(18),
          paddingText(text: 'Bonus (Guided Meditations)'),
          h(6),
          arrowRow(
              text:
                  '${planDetails?.details?.revive?.split('\n').first.replaceFirst('*', '')}'),
          (planDetails?.planKey == "diamond")
              ? const SizedBox()
              : arrowRow(
                  text:
                      '${planDetails?.details?.revive?.split('\n').last.replaceFirst('*', '')}'),
          h(18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: customElevatedButton(
              title: 'De activate',
              onTap: () {},
            ),
          ),
          h(36)
        ],
      );
    } else {
      return Center(
          child: outfitText(
              text: "You Have no plan yet", color: textColor29, fontWeight: FontWeight.w500, fontSize: 20));
    }
  }

  Widget paddingText({required String text}) {
    return Row(
      children: [
        const ImageView(
          height: 19,
          fit: BoxFit.cover,
          path: AssetConstants.arrowRight,
        ),
        const SizedBox(width: 18),
        outfitText(text: text, color: primaryColor, fontSize: 18, fontWeight: FontWeight.w600),
      ],
    );
  }

  Widget arrowRow({required String text}) {
    return Padding(
      padding: padding41,
      child: outfitText(
          text: text, fontWeight: FontWeight.w500, color: grey9, fontSize: 15, textAlign: TextAlign.start),
    );
  }
}
