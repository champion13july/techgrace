import '../export/export.dart';

snackBar({required BuildContext context, required String message}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: outfitText(text: message, color: white),
      // backgroundColor: primaryColor,
      backgroundColor: lightColorScheme.secondary,
    ),
  );
}
