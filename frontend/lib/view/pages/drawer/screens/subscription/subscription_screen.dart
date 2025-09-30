import '../../../../../core/export/export.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<ProfileProvider>().getProfile();
      context.read<SubscriptionProvider>().getAllPlan();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Subscription'),
      body: _buildUi(),
    );
  }

  Widget _buildUi() {
    var planDetails = context.watch<ProfileProvider>().getSubscription?.plan;
    var subscription = context.watch<ProfileProvider>().getSubscription;

    if (context.read<SubscriptionProvider>().status != "") {
      return Center(
        child: outfitText(
            text: context.read<SubscriptionProvider>().status,
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: textColor29,
            textAlign: TextAlign.center),
      );
    } else if (context.read<SubscriptionProvider>().loader) {
      return customLoader();
    } else {
      return ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          h(38),
          const Center(
            child: ImageView(
              path: AssetConstants.appLogo,
              height: 46,
              fit: BoxFit.cover,
            ),
          ),
          constHeight20(),
          outfitText(
              text: 'Select Your Subscription',
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: textColor29,
              textAlign: TextAlign.center),
          constHeight10(),
          outfitText(
              text: 'Select your Health Membership',
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: grey9,
              textAlign: TextAlign.center),
          h(26),
          Padding(
            padding: paddingH,
            child: DynamicHeightGridView(
              crossAxisSpacing: 16,
              mainAxisSpacing: 24,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              builder: (BuildContext context, int index) {
                var data = context.watch<SubscriptionProvider>().subscriptionList[index];
                // var data = plans[index];
                return Material(
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.of(context).pushNamed(AppRoutes.subscriptionDataPage, arguments: data);
                    },
                    child: Ink(
                      decoration: ShapeDecoration(
                        color: (subscription?.status == showData)
                            ? (data?.planId == subscription?.planId)
                                ? secondaryColor
                                : grey200
                            : grey200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      padding: paddingA,
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: Container(
                              height: 74,
                              width: 74,
                              color: primaryColor,
                              child: Center(
                                child: ImageView(
                                  height: 50,
                                  fit: BoxFit.cover,
                                  path: getImage(
                                    key: data?.planKey ?? '',
                                  ),
                                ),
                              ),
                            ),
                          ),
                          constHeight10(),
                          outfitText(
                              text: "${data?.title?.characters.first.toUpperCase()}${data?.title?.substring(1)} Health",
                              color: textColor29,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center,
                              fontSize: 16),
                          // TODO : We Hide this
                          // h(6),
                          // outfitText(
                          //     text: "(${data?.therapySessions} Sound therapy sessions)",
                          //     fontSize: 10,
                          //     color: grey9,
                          //     textAlign: TextAlign.center,
                          //     fontWeight: FontWeight.w400),
                          constHeight10(),
                          Container(
                            decoration: ShapeDecoration(
                              color: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
                            child: outfitText(
                                text: "₹ ${Platform.isIOS ? data?.applePrice : data?.price}",
                                color: white,
                                fontSize: 14,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
              itemCount: context.watch<SubscriptionProvider>().subscriptionList.length,
              crossAxisCount: 2,
            ),
          )
        ],
      );
    }
  }
}

String getImage({required String key}) {
  switch (key) {
    case "":
      return "";
    case "bronze":
      return AssetConstants.bronze;
    case "silver":
      return AssetConstants.silver;
    case "diamond":
      return AssetConstants.diamond;
    case "gold":
      return AssetConstants.silver2;
    default:
      return AssetConstants.noImage;
  }
}
