import 'package:jv_scan_new/view/pages/drawer/widget/profile_field.dart';

import '../../../../../core/export/export.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
      appBar: drawerAppBar(context: context, title: 'Profile'),
      body: _buildUi(context: context),
    );
  }

  Widget _buildUi({required BuildContext context}) {
    // if (context.read<ProfileProvider>().msg != "") {
    //   return Center(
    //     child: outfitText(
    //         text: context.watch<ProfileProvider>().msg,
    //         color: textColor29,
    //         fontSize: 20,
    //         fontWeight: FontWeight.w500),
    //   );
    // } else
    if (context.read<ProfileProvider>().loader == false) {
      return Padding(
        padding: paddingH,
        child: Column(
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: const ShapeDecoration(shape: OvalBorder(), color: blueD9),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: const ImageView(path: AssetConstants.avatar, fit: BoxFit.cover),
              ),
            ),
            h(16),
            outfitText(
                text: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.name ?? "",
                color: textColor29,
                fontSize: 20,
                fontWeight: FontWeight.w500),
            outfitText(
                text: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.email ?? "",
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: grey9),
            h(24),
            SizedBox(
              width: 76,
              height: 34,
              child: customElevatedButton(
                title: 'Edit',
                onTap: () {
                  context
                      .read<ProfileProvider>()
                      .setMobile(context.read<ProfileProvider>().getUserDataModel?.data?.user?.mobile);
                  Navigator.of(context).pushNamed(AppRoutes.editProfileScreen,
                      arguments: context.read<ProfileProvider>().getUserDataModel);
                },
              ),
            ),
            h(33),
            profileField(
                imagePath: AssetConstants.user,
                title: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.name ?? ""),
            h(18),
            profileField(
                imagePath: AssetConstants.sms,
                title: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.email ?? ""),
            h(18),
            profileField(
                imagePath: AssetConstants.call,
                title: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.mobile ?? ""),
          ],
        ),
      );
    } else {
      return customLoader();
    }
  }
}
