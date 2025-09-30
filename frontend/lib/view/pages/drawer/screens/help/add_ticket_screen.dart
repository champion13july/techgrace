import '../../../../../core/export/export.dart';

class AddTicketScreen extends StatefulWidget {
  const AddTicketScreen({super.key});

  @override
  State<AddTicketScreen> createState() => _AddTicketScreenState();
}

class _AddTicketScreenState extends State<AddTicketScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<TicketProvider>().onTapClose();
    });
  }

  TextEditingController subjectController = TextEditingController();
  TextEditingController issueController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: drawerAppBar(context: context, title: 'New Ticket'),
      body: Padding(
        padding: paddingH,
        child: Column(
          children: [
            customTextFiled(hintText: 'Enter the subject', controller: subjectController),
            h(34),
            customTextFiled(hintText: 'Write your issue in detail', controller: issueController),
            h(21),
            Container(
              width: double.infinity,
              height: 161,
              decoration: ShapeDecoration(
                color: secondaryFB,
                shape: RoundedRectangleBorder(
                  side: const BorderSide(width: 1.50, color: systemColor),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: (context.watch<TicketProvider>().file != null &&
                      context.watch<TicketProvider>().file?.path != "")
                  ? Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(
                            File(context.watch<TicketProvider>().file?.path ?? ""),
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 161,
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: IconButton(
                            onPressed: () {
                              context.read<TicketProvider>().onTapClose();
                            },
                            icon: const Icon(
                              Icons.close,
                              color: secondaryColor,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const ImageView(
                          path: AssetConstants.cloud,
                        ),
                        h(27),
                        InkWell(
                          onTap: () async {
                            context.read<TicketProvider>().getImage();
                          },
                          child: Container(
                            width: 89,
                            height: 28,
                            decoration: ShapeDecoration(
                              color: primaryColor,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                            ),
                            alignment: Alignment.center,
                            child: outfitText(
                                text: 'Upload File', color: white, fontSize: 10, fontWeight: FontWeight.w500),
                          ),
                        )
                      ],
                    ),
            ),
            const Spacer(),
            (context.watch<TicketProvider>().loader)
                ? customLoader()
                : Padding(
                    padding: paddingH,
                    child: customElevatedButton(
                      title: 'Submit',
                      onTap: () {
                        context.read<TicketProvider>().setLoader(true);
                        if (subjectController.text == "") {
                          context.read<TicketProvider>().setLoader(false);
                          showToast(msg: 'Subject can\'t be left blank.');
                        } else if (issueController.text == "") {
                          context.read<TicketProvider>().setLoader(false);
                          showToast(msg: 'Issue can\'t be left blank.');
                        } else if (context.read<TicketProvider>().file == null ||
                            context.read<TicketProvider>().file?.path == "") {
                          context.read<TicketProvider>().setLoader(false);
                          showToast(msg: 'Please upload File.');
                        } else {
                          context.read<TicketProvider>().createTicket(
                              subject: subjectController.text,
                              issue: issueController.text,
                              fileImage: context.read<TicketProvider>().file!);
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
}
