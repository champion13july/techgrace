import '../../../../../core/export/export.dart';

Widget reportCard(
    {required String plan,
    required String date,
    required VoidCallback onTapTherapy,
    required VoidCallback onTapReport,
    bool showTherapyButton = true,
    bool showReportButton = true}) {
  return Container(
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
    margin: const EdgeInsets.only(top: 15),
    // padding: paddingA,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          height: 42,
          decoration: const BoxDecoration(
            color: secondaryColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(14),
              topRight: Radius.circular(14),
            ),
          ),
          padding: paddingH,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // outfitText(text: 'Plan : $plan', color: primaryColor, fontSize: 16, fontWeight: FontWeight.w500),
              outfitText(text: 'Date : $date', color: primaryColor, fontSize: 16, fontWeight: FontWeight.w500),
            ],
          ),
        ),
        Padding(
          padding: paddingA,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ImageView(
                    path: AssetConstants.graph,
                  ),
                  w(16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        outfitText(text: 'Report', fontWeight: FontWeight.w500, fontSize: 16, color: textColor29),
                        h(6),
                        // outfitText(
                        //     text: 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
                        //     color: grey9,
                        //     fontSize: 10,
                        //     fontWeight: FontWeight.w400),
                      ],
                    ),
                  )
                ],
              ),
              h(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  (showTherapyButton)
                      ? Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: customButton(
                            title: 'Sound Therapy',
                            onTap: onTapTherapy,
                          ),
                        ),
                        (showReportButton) ? w(16) : const SizedBox()
                      ],
                    ),
                  )
                      : const SizedBox(),
                  (showReportButton)
                      ? Expanded(
                    child: customButton(
                      title: 'View Report',
                      color: secondaryColor,
                      onTap: onTapReport,
                    ),
                  )
                      : const SizedBox(),
                ],
              ),
            ],
          ),
        ),

      ],
    ),
  );
}

Widget customButton({required String title, required VoidCallback onTap, Color color = primaryColor}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: ShapeDecoration(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      alignment: Alignment.center,
      child: outfitText(
          text: title,
          color: (color == primaryColor) ? white : primaryColor,
          fontSize: 12,
          fontWeight: FontWeight.w500),
    ),
  );
}
