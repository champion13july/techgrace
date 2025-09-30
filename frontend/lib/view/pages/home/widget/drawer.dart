import 'package:jv_scan_new/view/pages/drawer/widget/delete_account_dialog.dart';
import 'package:jv_scan_new/view/pages/drawer/widget/log_out_dialog.dart';

import '../../../../core/export/export.dart';

Drawer drawer({required BuildContext context, required String name, required String email}) {
  List<DrawerModel> drawerList = getList(context: context);
  return Drawer(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
    backgroundColor: backGround,
    surfaceTintColor: backGround,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        h(66),
        Row(
          children: [
            constWidth10(),
            Container(
              height: sizer(context, 0.066),
              width: sizer(context, 0.066),
              decoration: const ShapeDecoration(
                shape: OvalBorder(),
                color: blueD9,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: const ImageView(
                  path: AssetConstants.avatar,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            constWidth10(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                outfitText(
                    text: context.watch<ProfileProvider>().getUsername,
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: textColor3B),
                outfitText(
                    text: context.watch<ProfileProvider>().getEmail,
                    color: grey9,
                    fontSize: 12,
                    fontWeight: FontWeight.w400)
              ],
            ),
          ],
        ),
        constHeight20(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            children: [
              constHeight10(),
              ...drawerList.map(
                  (e) => drawerTile(imagePath: e.icon, title: e.title, onTap: e.onTap, context: context)),
              constHeight20(),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget drawerTile(
    {required String imagePath,
    required String title,
    required VoidCallback onTap,
    required BuildContext context}) {
  return InkWell(
    onTap: onTap,
    child: Ink(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors:
                (title == context.watch<DrawerProvider>().title) ? linearGradient : [backGround, backGround]),
      ),
      child: Row(
        children: [
          ImageView(
            path: imagePath,
            height: 22,
            width: 22,
            fit: BoxFit.cover,
          ),
          w(23),
          outfitText(
              text: title,
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: (title == context.watch<DrawerProvider>().title) ? primaryColor : grey9)
        ],
      ),
    ),
  );
}

List<DrawerModel> getList({required BuildContext context}) {
  return [
    DrawerModel(
      icon: AssetConstants.profile,
      title: 'Profile',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Profile');
        if (context.read<DrawerProvider>().title == 'Profile') {
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.profileScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.document,
      title: 'My Report',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('My Report');
        if (context.read<DrawerProvider>().title == 'My Report') {
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.myReportScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.task,
      title: 'My Plans',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('My Plans');
        if (context.read<DrawerProvider>().title == 'My Plans') {
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.planScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.wallet,
      title: 'Subscription',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Subscription');
        if (context.read<DrawerProvider>().title == 'Subscription') {
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.subscriptionScreen);
        }
      },
    ),
    // DrawerModel(
    //   icon: AssetConstants.notification,
    //   title: 'Notifications',
    //   onTap: () {
    //     context.read<DrawerProvider>().setDrawerTitle('Notifications');
    //     if (context.read<DrawerProvider>().title == 'Notifications') {
    //       Navigator.of(context).pop();
    //       Navigator.of(context).pushNamed(AppRoutes.notificationScreen);
    //     }
    //   },
    // ),
    DrawerModel(
      icon: AssetConstants.people,
      title: 'About Us',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('About Us');
        if (context.read<DrawerProvider>().title == 'About Us') {
          context.read<DrawerProvider>().changeIndex(0);
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.webViewScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.shield,
      title: 'Privacy policy',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Privacy policy');
        if (context.read<DrawerProvider>().title == 'Privacy policy') {
          context.read<DrawerProvider>().changeIndex(2);
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.webViewScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.userSearch,
      title: 'References',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('References');
        if (context.read<DrawerProvider>().title == 'References') {
          context.read<DrawerProvider>().changeIndex(3);
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.webViewScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.userSquare,
      title: 'FAQs',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('FAQs');
        if (context.read<DrawerProvider>().title == 'FAQs') {
          context.read<DrawerProvider>().changeIndex(1);
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.webViewScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.info,
      title: 'Help',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Help');
        if (context.read<DrawerProvider>().title == 'Help') {
          Navigator.of(context).pop();
          Navigator.of(context).pushNamed(AppRoutes.helpScreen);
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.trash2,
      title: 'Delete Account',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Delete Account');
        if (context.read<DrawerProvider>().title == 'Delete Account') {
          Navigator.of(context).pop();
          showDialog(
            context: context,
            builder: (context) => deleteAccountDialog(context: context),
          );
        }
      },
    ),
    DrawerModel(
      icon: AssetConstants.logout,
      title: 'Logout',
      onTap: () {
        context.read<DrawerProvider>().setDrawerTitle('Logout');
        if (context.read<DrawerProvider>().title == 'Logout') {
          Navigator.of(context).pop();
          showDialog(
            context: context,
            builder: (context) => logOutDialog(context: context),
          );
        }
      },
    ),
  ];
}
