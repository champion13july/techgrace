import 'package:jv_scan_new/core/model/init_sub_model.dart' as init;
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../../core/export/vm_export.dart';

class SubscriptionProvider extends ChangeNotifier {
  bool loader = false;
  String status = "";
  List<PlanResult?> subscriptionList = [];

  setLoader(value) {
    loader = value;
    notifyListeners();
  }

  GetAllPlanModel? getAllPlanModel;

  setStatusValue(value) {
    status = value;
    notifyListeners();
  }

  Future<void> getAllPlan() async {
    setLoader(true);
    setStatusValue("");
    notifyListeners();
    subscriptionList = [];
    notifyListeners();
    // getAllPlanModel = await ApiHelper.apiHelper.getAllPlan();
    GetAllPlanModel? allPlan = await ApiHelper.apiHelper.getAllPlan();
    subscriptionList = allPlan?.data ?? [];

    // if (allPlan?['status'] == "success") notifyListeners();
    // customPrint("allPlan $allPlan");
    // allPlan?['data']?.forEach((key, value) {
    //   Map<String, dynamic> data = value[0];
    //   data["key"] = key;
    //   Bronze model = Bronze.fromJson(data);
    //
    //   // TODO : Hide Plan logic is Here
    //   /// Show All Plan
    //   // subscriptionList.add(model);
    //   /// Show only Bronze plan
    //   print("key =>> ${key}");
    //   if (key == "bronze") {
    //     subscriptionList.add(model);
    //   }
    //
    //   /// Show only Testing plan
    //   // if (key == "Testing") {
    //   //   subscriptionList.add(model);
    //   // }
    //
    //   customPrint("plan data $subscriptionList");
    // });
    if (subscriptionList.isNotEmpty) {
      setLoader(false);
    }
    // if (getAllPlanModel?.status == "success")
    // if (allPlan?['status'] == "success") {
    //   // Data? data = getAllPlanModel?.data;
    //   // customPrint("Data ${data}");
    //   // subscriptionList.add(data?.bronze![0]);
    //   // subscriptionList.add(data?.silver![0]);
    //   // subscriptionList.add(data?.gold![0]);
    //   // subscriptionList.add(data?.diamond![0]);
    //   setLoader(false);
    //   notifyListeners();
    // } else {
    //   setLoader(false);
    //   // setStatusValue("${getAllPlanModel?.status}");
    //   notifyListeners();
    // }
    notifyListeners();
  }

  init.InitSubscriptionModel? initSubscriptionModel;

  Future<void> initSub({required String planId}) async {
    setLoader(true);
    initSubscriptionModel = await ApiHelper.apiHelper.initSub(planId: planId);
    customPrint("planId $planId");
    customPrint("planKey initSubscriptionModel $initSubscriptionModel");
    if (initSubscriptionModel?.status == "success") {
      setLoader(false);
      customPrint("${initSubscriptionModel?.data?.orderId}");
      openCheckOut(orderIdForPayment: '${initSubscriptionModel?.data?.orderId}');
    } else {
      setLoader(false);
      snackBar(context: navigatorKey.currentState!.context, message: "${initSubscriptionModel?.status}");
      notifyListeners();
    }
    notifyListeners();
  }

  initiateRazorPay() {
    orderId = '';
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
    notifyListeners();
  }

  String orderId = '';
  late Razorpay _razorpay;

  void openCheckOut({required String orderIdForPayment}) {
    orderId = orderIdForPayment;
    notifyListeners();
    customPrint(orderId);
    customPrint('openCheck => $orderIdForPayment');
    customPrint(
        'openCheck navigatorKey.currentState!.context.read<ProfileProvider>().getMobile=> ${navigatorKey.currentState!.context.read<ProfileProvider>().getMobile}');
    customPrint(
        'openCheck navigatorKey.currentState!.context.read<ProfileProvider>().getEmail=> ${navigatorKey.currentState!.context.read<ProfileProvider>().getEmail}');
    var options = {
      'key': 'rzp_live_rGgVjU4Mi8Lpls',
      // 'key': 'rzp_test_dif0BqzI0V3UpK',
      // 'key': 'rzp_test_Yz8d849dbZRiWr',
      'name': 'JvScan.',
      'description': 'Reports',
      'order_id': orderIdForPayment,
      'retry': {'enabled': true, 'max_count': 1},
      'send_sms_hash': false,
      'prefill': {
        'contact': navigatorKey.currentState!.context.read<ProfileProvider>().getMobile,
        'email': navigatorKey.currentState!.context.read<ProfileProvider>().getEmail
      },
      'method': {
        'netbanking': false,
        'card': false,
        'upi': true,
        'wallet': false,
        'emi': false,
        'paylater': false,
        'bank': false,
      },
      'config': {
        'display': {
          'hide': [
            {
              'method': 'netbanking',
            },
          ],
          'preferences': {
            'show_default_blocks': true,
          },
        },
      }
    };
    customPrint("openCheck => options $options");
    try {
      customPrint('openCheck => $orderIdForPayment');
      _razorpay.open(options);
    } catch (e) {
      customPrint('Open Error: e $e');
    }
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    customPrint(
        '_handlePaymentSuccess ====>>>>> Success Response: $response=====${response.signature}=====${response.orderId}====${response.paymentId}');
    customPrint(
        "Razorpay Success ===>>>> signature : ${response.signature} || orderId : ${response.orderId} || paymentId : ${response.paymentId}");
    await finalize(
      razorpay_order_id: orderId,
      razorpay_payment_id: response.paymentId ?? "",
      razorpay_signature: response.signature ?? "",
    ).then((value) {
      if (value == "active") {
        Navigator.of(navigatorKey.currentState!.context).pushNamed(AppRoutes.successScreen);
      }
    });
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    customPrint(
        'Error Response _handlePaymentError ===>>> : $response || ${response.error} || ${response.message} || ${response.code}');
    customPrint("${response.message}");
    customPrint("${response.error}");
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    customPrint('External SDK Response _handleExternalWallet ===>>> : $response || ${response.walletName}');
  }

  finalize(
      {required String razorpay_order_id,
      required String razorpay_payment_id,
      required String razorpay_signature}) async {
    var response = await ApiHelper.apiHelper.finalize(
        razorpay_order_id: razorpay_order_id,
        razorpay_payment_id: razorpay_payment_id,
        razorpay_signature: razorpay_signature);
    if (response?.data["data"]["subscriptionStatus"] == "active") {
      snackBar(context: navigatorKey.currentState!.context, message: 'Plan Active Successfully');
      return "active";
    }
  }
}
