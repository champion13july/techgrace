import 'package:jv_scan_new/core/model/get_me_model.dart';
import '../../../../../core/export/export.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  GetMeModel? getUserDataModel;
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController userNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      emailController.text = getUserDataModel?.data?.user?.email ?? "";
      mobileController.text = getUserDataModel?.data?.user?.mobile ?? "";
      userNameController.text = getUserDataModel?.data?.user?.name ?? "";
    });
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    getUserDataModel = ModalRoute.of(context)?.settings.arguments as GetMeModel;
  }

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: drawerAppBar(context: context, title: 'Profile'),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: const ShapeDecoration(shape: OvalBorder(), color: blueD9),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: const ImageView(path: AssetConstants.avatar, fit: BoxFit.cover),
                ),
              ),
              h(16),
              outfitText(
                  text: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.name ?? "",
                  color: textColor29,
                  fontSize: 20,
                  fontWeight: FontWeight.w500),
              outfitText(
                  text: context.watch<ProfileProvider>().getUserDataModel?.data?.user?.email ?? "",
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: grey9),
              h(24),
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: paddingH,
                    children: [
                      customTextFiled(
                        // readOnly: true,
                        keyboardType: TextInputType.name,
                        validator: userNameValidation(),
                        textCapitalization: TextCapitalization.sentences,
                        controller: userNameController,
                        hintText: 'Full Name',
                        prefixIcon: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ImageView(
                              path: AssetConstants.user,
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                              color: primaryColor,
                            ),
                          ],
                        ),
                      ),
                      h(18),
                      customTextFiled(
                        keyboardType: TextInputType.emailAddress,
                        validator: emailValidator(),
                        controller: emailController,
                        hintText: 'Email',
                        prefixIcon: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ImageView(
                              path: AssetConstants.sms,
                              height: 24,
                              width: 24,
                              fit: BoxFit.cover,
                              color: primaryColor,
                            ),
                          ],
                        ),
                      ),
                      h(18),
                      customPhoneNumberFiled(
                        readOnly: true,
                        isDisable: true,
                        textEditingController: mobileController,
                        onChangeCountry: (value) {
                          customPrint("${value.dialCode}");
                          context.read<ProfileProvider>().setCountryCode(value.dialCode);
                        },
                        // onChanged: (value) {
                        //   customPrint(value);
                        //   context.read<ProfileProvider>().setMobile(value);
                        // },
                      ),
                      h(18),
                    ],
                  ),
                ),
              ),
              (context.watch<ProfileProvider>().loader)
                  ? customLoader()
                  : Padding(
                      padding: padding41,
                      child: customElevatedButton(
                        title: 'Save changes',
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<ProfileProvider>().updateData(
                                username: userNameController.text,
                                phone_no: mobileController.text,
                                cCode: context.read<ProfileProvider>().countryCode,
                                email: emailController.text);
                          }
                        },
                      ),
                    ),
              h(36)
            ],
          ),
        ),
      ),
    );
  }
}
