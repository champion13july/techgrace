import 'package:jv_scan_new/core/services/subscription_manager.dart';
import 'package:jv_scan_new/view/pages/drawer/widget/sub_data_dialog.dart';

import '../../../../../core/export/export.dart';

class SubscriptionDataPage extends StatefulWidget {
  const SubscriptionDataPage({super.key});

  @override
  State<SubscriptionDataPage> createState() => _SubscriptionDataPageState();
}

class _SubscriptionDataPageState extends State<SubscriptionDataPage> {
  late SubscriptionManager subscriptionManager;

  @override
  void initState() {
    super.initState();
    subscriptionManager = SubscriptionManager();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<SubscriptionProvider>().initiateRazorPay();
      context.read<ProfileProvider>().getProfile();
      if (Platform.isIOS) {
        subscriptionManager.listenToPurchases((receipt, productId) {
          subscriptionManager.sendReceiptToBackend(receipt, productId);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    PlanResult bronzeModel = ModalRoute.of(context)?.settings.arguments as PlanResult;

    var planDetails = context.watch<ProfileProvider>().getSubscription?.plan;
    var subscription = context.watch<ProfileProvider>().getSubscription;
    customPrint("${bronzeModel.price}");
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Subscription'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: paddingH,
                children: [
                  const Center(
                    child: ImageView(
                      path: AssetConstants.appLogo,
                      height: 39,
                      fit: BoxFit.cover,
                    ),
                  ),
                  h(40),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: grey200,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        outfitText(
                            text:
                                '${bronzeModel.title?.characters.first.toUpperCase()}${bronzeModel.title?.substring(1)} Health Membership',
                            fontWeight: FontWeight.w500,
                            fontSize: 24,
                            color: primaryColor,
                            textAlign: TextAlign.center),
                        h(30),
                        Center(
                          child: ImageView(
                            path: (bronzeModel.planKey == "bronze")
                                ? AssetConstants.bronze
                                : (bronzeModel.planKey == "silver")
                                    ? AssetConstants.silver
                                    : (bronzeModel.planKey == "gold")
                                        ? AssetConstants.silver2
                                        : AssetConstants.diamond,
                            height: 108,
                            fit: BoxFit.cover,
                          ),
                        ),
                        h(31),
                        paddingText(text: 'Jv - scan usage'),
                        h(6),
                        // TODO : Complete Here
                        // arrowRow(text: "${bronzeModel.usage}"),
                        h(18),
                        paddingText(text: 'Sound Therapy'),
                        h(6),
                        arrowRow(text: '${bronzeModel.details?.soundPrescriptions}'),
                        h(18),
                        paddingText(text: 'Bonus (Guided Meditations)'),
                        h(6),
                        arrowRow(text: '${bronzeModel.details?.revive?.split('\n').first.replaceFirst('*', '')}'),
                        (bronzeModel.planKey == "diamond")
                            ? const SizedBox()
                            : arrowRow(text: '${bronzeModel.details?.revive?.split('\n').last.replaceFirst('*', '')}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            (context.watch<SubscriptionProvider>().loader)
                ? customLoader()
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: customElevatedButton(
                      title: (subscription?.status == showData) ? 'Your plan has been activated' : 'Activate',
                      onTap: () {
                        if (subscription?.status == showData) {
                          showDialog(
                            context: context,
                            builder: (context) => subDataDialog(subscription, context),
                          );
                        } else {
                          customPrint("planKey ${bronzeModel.planKey}");
                          customPrint("applePrice ${bronzeModel.applePrice}");
                          customPrint("appleProductId ${bronzeModel.appleProductId}");
                          if (Platform.isIOS) {
                            handleSubscribe(bronzeModel);
                          } else {
                            context.read<SubscriptionProvider>().initSub(planId: "${bronzeModel.planId}");
                          }
                        }
                      },
                    ),
                  ),
            h(36)
          ],
        ),
      ),
    );
  }

  Future<void> handleSubscribe(PlanResult bronzeModel) async {
    final available = await subscriptionManager.initConnection();
    if (!available) {
      debugPrint("❌ IAP Not Available");
      return;
    }

    await subscriptionManager.notifyServerIntent(bronzeModel.appleProductId ?? "");

    print(bronzeModel.appleProductId ?? "");

    final products = await subscriptionManager
        .loadProducts([bronzeModel.appleProductId ?? "", "bronze_test_1_moth", "com.jvscan.bronze", "bronze_1_month"]);

    if (products.isEmpty) {
      debugPrint("❌ Product not found in App Store");
      return;
    }

    await subscriptionManager.purchaseProduct(products.first);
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
      child:
          outfitText(text: text, fontWeight: FontWeight.w500, color: grey9, fontSize: 15, textAlign: TextAlign.start),
    );
  }
}
