import '../../core/export/export.dart';

Widget otpField(
    {required BuildContext context,
    required int length,
    Function(String otp)? onCompleted,
    Function(String)? onChanged,
    Color? borderColor}) {
  return PinCodeTextField(
    length: length,
    appContext: context,
    keyboardType: TextInputType.phone,
    cursorColor: systemColor,
    backgroundColor: Colors.transparent,
    textStyle: outfitStyle(color: textColor3B, fontSize: 16, fontWeight: FontWeight.w400),
    pinTheme: PinTheme(
      shape: PinCodeFieldShape.box,
      borderRadius: BorderRadius.circular(7),
      fieldHeight: sizer(context, 0.058),
      fieldWidth: sizer(context, 0.065),
      activeFillColor: backGround,
      selectedFillColor: backGround,
      selectedColor: primaryColor,
      inactiveColor: borderColor ?? systemColor,
      activeColor: borderColor ?? systemColor,
      inactiveFillColor: Colors.transparent,
    ),
    enableActiveFill: true,
    onCompleted: onCompleted,
    onChanged: onChanged,
  );
}
