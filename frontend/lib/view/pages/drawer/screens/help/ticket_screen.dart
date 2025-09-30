import '../../../../../core/export/export.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  @override
  Widget build(BuildContext context) {
    GetTicketModel getTicketModel = ModalRoute.of(context)?.settings.arguments as GetTicketModel;
    return Scaffold(
      appBar: drawerAppBar(context: context, title: 'Ticket'),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(24),
          margin: paddingH,
          width: double.infinity,
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            shadows: const [
              BoxShadow(
                color: shadowColor,
                blurRadius: 14,
                offset: Offset(0, 4),
                spreadRadius: 0,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Name :  ',
                      style: outfitStyle(color: textColor29, fontWeight: FontWeight.w500, fontSize: 16),
                    ),
                    TextSpan(
                      text: '${getTicketModel.name}',
                      style: outfitStyle(fontSize: 16, fontWeight: FontWeight.w500, color: grey9),
                    ),
                  ],
                ),
              ),
              h(18),
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                    text: 'Status :  ',
                    style: outfitStyle(color: textColor29, fontWeight: FontWeight.w500, fontSize: 16),
                  ),
                  TextSpan(
                    text: (getTicketModel.isActive == true) ? 'Ticket Active' : 'Ticket Active',
                    style: outfitStyle(fontSize: 16, fontWeight: FontWeight.w500, color: grey9),
                  ),
                ]),
              ),
              h(18),
              (getTicketModel.image != null)
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: ImageView(
                        path: getTicketModel.image,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 251,
                      ),
                    )
                  : const SizedBox(),
              constHeight20(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: ShapeDecoration(
                  color: greyF2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: outfitText(text: '${getTicketModel.description}'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
