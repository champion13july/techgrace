import '../../../../../core/export/export.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<TicketProvider>().getAllTickets();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Help'),
      body: SafeArea(
        child: Stack(
          children: [
            _buildUi(),
            Align(
              alignment: Alignment.bottomRight,
              child: InkWell(
                onTap: () {
                  Navigator.of(context).pushNamed(AppRoutes.addTicketScreen);
                },
                child: Container(
                  decoration: ShapeDecoration(
                    color: secondaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  margin: const EdgeInsets.only(bottom: 45, right: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const ImageView(
                        path: AssetConstants.edit,
                      ),
                      w(12),
                      outfitText(
                          text: 'New Ticket', fontWeight: FontWeight.w500, fontSize: 14, color: primaryColor)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUi() {
    if (context.watch<TicketProvider>().loader) {
      return customLoader();
    } else if (context.watch<TicketProvider>().getAllTicketList.isEmpty) {
      return Center(
        child: Column(
          children: [
            h(70),
            outfitText(
                text: 'Help - Get in touch with us',
                fontWeight: FontWeight.w500,
                fontSize: 20,
                color: textColor29),
            h(16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: outfitText(
                  text:
                      'If you have any questions or comments about our services, or for booking an appointment please contact us!',
                  color: grey9,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  textAlign: TextAlign.center),
            ),
          ],
        ),
      );
    } else {
      return ListView.builder(
        padding: paddingH,
        itemBuilder: (context, index) => InkWell(
          onTap: () {
            Navigator.of(context).pushNamed(AppRoutes.ticketScreen,
                arguments: context.read<TicketProvider>().getAllTicketList[index]);
          },
          child: Column(
            children: [
              Container(
                color: secondaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                child: Row(
                  children: [
                    const ImageView(
                      path: AssetConstants.ticket,
                    ),
                    w(16),
                    outfitText(
                        text:
                            'Ticket No. #${context.watch<TicketProvider>().getAllTicketList[index].ticketId}',
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 16),
                    const Spacer(),
                    // const ImageView(
                    //   path: AssetConstants.trash2,
                    //   color: errorColor,
                    // ),
                  ],
                ),
              ),
              h(18),
              Container(
                width: double.infinity,
                padding: paddingA,
                decoration: ShapeDecoration(
                  color: white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  shadows: const [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: 14,
                      offset: Offset(0, 4),
                      spreadRadius: 0,
                    )
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: SizedBox(
                        height: 25,
                        width: 25,
                        child: ImageView(
                          path: '${context.watch<TicketProvider>().getAllTicketList[index].image}',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    w(16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        outfitText(
                            text: '${context.watch<TicketProvider>().getAllTicketList[index].name}',
                            color: textColor29,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                        outfitText(
                            text: '${context.watch<TicketProvider>().getAllTicketList[index].description}',
                            color: grey9,
                            fontWeight: FontWeight.w500,
                            fontSize: 16),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      decoration: ShapeDecoration(
                        color: primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const ImageView(
                            path: AssetConstants.clock,
                          ),
                          w(6),
                          outfitText(
                              text:
                                  '${context.watch<TicketProvider>().getAllTicketList[index].raisedAt?.hour} : ${context.watch<TicketProvider>().getAllTicketList[index].raisedAt?.minute}',
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: white)
                        ],
                      ),
                    )
                  ],
                ),
              ),
              h(18)
            ],
          ),
        ),
        itemCount: context.watch<TicketProvider>().getAllTicketList.length,
      );
    }
  }
}
