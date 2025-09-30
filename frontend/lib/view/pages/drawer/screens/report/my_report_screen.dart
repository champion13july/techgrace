import 'package:intl/intl.dart';
import 'package:jv_scan_new/core/services/api_helper.dart';

import '../../../../../core/export/export.dart';

class MyReportScreen extends StatefulWidget {
  const MyReportScreen({super.key});

  @override
  State<MyReportScreen> createState() => _MyReportScreenState();
}

class _MyReportScreenState extends State<MyReportScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MyReportProvider>().getMyReport();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'My Report'),
      body: SafeArea(child: _buildUi()),
    );
  }

  Widget _buildUi() {
    if (context.read<MyReportProvider>().loader) {
      return customLoader();
    } else if (context.watch<MyReportProvider>().reportList!.isEmpty) {
      return Center(
        child: outfitText(text: 'You have no report', color: textColor29, fontWeight: FontWeight.w500, fontSize: 20),
      );
    } else {
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: paddingH,
        itemBuilder: (context, index) => reportCard(
          plan: "",
          date: DateFormat("dd/MM/yy")
              .format(context.watch<MyReportProvider>().reportList?[index].createdAt ?? DateTime.parse("")),
          onTapTherapy: () async {
            await ApiHelper.apiHelper.getReportUrl(data: {
              "reportId": context.read<MyReportProvider>().reportList?[index].reportId,
              "pdfReport":
                  context.read<MyReportProvider>().reportList?[index].pdfReportStatus == 'success' ? true : false,
              "audioReport":
                  context.read<MyReportProvider>().reportList?[index].audioReportStatus == 'success' ? true : false
            }).then(
              (value) {
                print(value);
                Navigator.of(context)
                    .pushNamed(AppRoutes.soundTherapyScreen, arguments: '${value?.data['data']['audioUrl'] ?? ''}');
              },
            );
          },
          onTapReport: () async {
            await ApiHelper.apiHelper.getReportUrl(data: {
              "reportId": context.read<MyReportProvider>().reportList?[index].reportId,
              "pdfReport":
                  context.read<MyReportProvider>().reportList?[index].pdfReportStatus == 'success' ? true : false,
              "audioReport":
                  context.read<MyReportProvider>().reportList?[index].audioReportStatus == 'success' ? true : false
            }).then(
              (value) {
                print(value);
                Navigator.of(context).pushNamed(AppRoutes.pdfScreen, arguments: {
                  "pdf_url": '${value?.data['data']['pdfUrl'] ?? ''}',
                  "audio_url": '${value?.data['data']['audioUrl'] ?? ''}',
                });
              },
            );
          },
          showTherapyButton:
              (context.watch<MyReportProvider>().reportList?[index].audioReportStatus == 'success') ? true : false,
          showReportButton:
              (context.watch<MyReportProvider>().reportList?[index].pdfReportStatus == 'success') ? true : false,
        ),
        itemCount: context.watch<MyReportProvider>().reportList?.length,
      );
    }
  }
}
