import '../../../../core/export/export.dart';

Widget profileField({required String imagePath, required String title}) {
  return Container(
    decoration: ShapeDecoration(
      color: backGround,
      shape: RoundedRectangleBorder(
        side: const BorderSide(width: 1.50, color: systemColor),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    padding: paddingA,
    child: Row(
      children: [
        ImageView(
          path: imagePath,
          height: 24,
          width: 24,
          color: primaryColor,
        ),
        constWidth10(),
        outfitText(text: title, color: textColor29, fontWeight: FontWeight.w500, fontSize: 16)
      ],
    ),
  );
}
