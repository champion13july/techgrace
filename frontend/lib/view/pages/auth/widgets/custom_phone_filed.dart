import 'package:country_code_picker/country_code_picker.dart';

import '../../../../core/export/export.dart';

Widget customPhoneNumberFiled(
    {ValueChanged<String>? onChanged,
    ValueChanged<CountryCode>? onChangeCountry,
    bool? showError,
    Color? hintTextColor,
    TextEditingController? textEditingController,
    String? hintText,
    bool? readOnly,
    bool? isDisable}) {
  return customTextFiled(
    readOnly: readOnly,
    isDisable: isDisable,
    controller: textEditingController,
    hintText: hintText ?? "00000 00000",
    hintTextColor: hintTextColor,
    hasError: showError,
    keyboardType: TextInputType.number,
    prefixIcon: Container(
      margin: const EdgeInsets.only(right: 10, bottom: 5, top: 5),
      padding: const EdgeInsets.only(left: 16, right: 5),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: showError == true ? errorColor : systemColor, width: 1.5),
        ),
      ),
      child: CountryCodePicker(
        builder: (data) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/${data?.flagUri}" ?? "",
                width: 22,
              ),
              w(5),
              outfitText(
                text: "(${data?.dialCode ?? " "})",
                fontSize: 14,
                color: textColor29,
                fontWeight: FontWeight.w400,
              ),
              w(2),
              const Icon(
                Icons.keyboard_arrow_down,
                color: grey9,
              )
            ],
          );
        },
        onChanged: onChangeCountry,
        initialSelection: 'IN',
        favorite: const ['+91', 'IN'],
        showCountryOnly: false,
        showOnlyCountryWhenClosed: false,
        alignLeft: false,
      ),
    ),
    validator: mobileNumberValidation(),
    onChanged: onChanged,
  );
}
