// ignore_for_file: use_build_context_synchronously, non_constant_identifier_names

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:http_parser/http_parser.dart';
import 'package:jv_scan_new/core/constants/api_constants.dart';
import 'package:jv_scan_new/core/constants/snack_bar.dart';
import 'package:jv_scan_new/core/model/exist_user__model.dart';
import 'package:jv_scan_new/core/model/get_all_plan_model.dart';
import 'package:jv_scan_new/core/model/get_me_model.dart' as model;
import 'package:jv_scan_new/core/model/get_report_model.dart';
import 'package:jv_scan_new/core/model/init_sub_model.dart';
import 'package:jv_scan_new/core/model/last_report_detail_model.dart';
import 'package:jv_scan_new/core/model/wave_upload_model.dart';
import 'package:jv_scan_new/core/services/notification_helper.dart';

import '../constants/constants.dart';
import '../model/get_ticket_model.dart';
import '../utils/custom_print.dart';
import '../utils/shr_helper.dart';

class ApiHelper {
  static final ApiHelper apiHelper = ApiHelper._();

  ApiHelper._();

  Dio dio = Dio();

  Future<model.GetMeModel> login({required String phone_no, required String password, required String cCode}) async {
    try {
      String fcmToken = await NotificationHelper.getFcmToken();

      var response = await dio.post(signIn,
          data: jsonEncode({"mobile": phone_no, "password": password, "cCode": cCode, "fcmToken": fcmToken}));
      model.GetMeModel existUserModel = model.GetMeModel.fromJson(response.data);
      return existUserModel;
    } on DioException catch (e) {
      final data = e.response?.data;

      if (data != null) {
        return model.GetMeModel(status: "Failed", message: "${data["message"]}");
      }
      customPrint("Errro =======>>>> ${e.response?.data['message']}===");
      return model.GetMeModel(message: "${e.response?.data['message']}");
    }
  }

  Future<model.ExistUserOldModel> loginOld({required String emailUserName, required String password}) async {
    try {
      var response = await dio.post(signInOld, data: jsonEncode({"username": emailUserName, "password": password}));
      model.ExistUserOldModel existUserModel =
          model.ExistUserOldModel.fromJson({"status": "success", "result": response.data});
      return existUserModel;
    } on DioException catch (e) {
      customPrint("Errro =======>>>> ${e.response?.data['message']}===");
      return model.ExistUserOldModel(status: "fail", message: "${e.response?.data['non_field_errors'][0]}");
    }
  }

  Future<model.GetMeModel> signUp({
    required String name,
    required String username,
    required String email,
    required String password,
    required String dob,
    required String cCode,
    required String social_auth_name,
    required String phone_no,
  }) async {
    String fcmToken = await NotificationHelper.getFcmToken();
    try {
      var response = await dio.post(register,
          data: jsonEncode({
            "name": username,
            "email": email,
            "password": password,
            "dob": dob,
            "mobile": phone_no,
            "cCode": cCode,
            "fcmToken": fcmToken
          }));
      Map<String, dynamic> userdata = await ShrHelper.shrHelper.getUserData();
      customPrint("userdata before ${userdata}");
      customPrint("response ${response}");
      customPrint("userdata afer ${userdata}");
      model.GetMeModel existUserModel = await model.GetMeModel.fromJson(response.data);
      return existUserModel;
    } on DioException catch (e) {
      if (e.response != null) {
        if (e.response?.statusCode == 400) {
          snackBar(context: navigatorKey.currentState!.context, message: "${e.message}");
        } else {
          snackBar(context: navigatorKey.currentState!.context, message: e.response!.data.toString());
        }
      }
      return model.GetMeModel(message: "${e.message}");
    }
  }

  Future<model.ExistUserOldModel> signUpOld({
    required String name,
    required String username,
    required String email,
    required String password,
    required String dob,
    required String city,
    required String country,
    required String social_auth_name,
    required String phone_no,
    required String cCode,
  }) async {
    String fcmToken = await NotificationHelper.getFcmToken();
    try {
      var response = await dio.post(registerOld,
          data: jsonEncode({
            "name": name,
            "username": username,
            "email": email,
            "password": password,
            "dob": dob,
            "cCode": cCode,
            "phone_no": phone_no,
            "fcmtoken": fcmToken,
            "city": city,
            "country": country,
            "social_auth_name": social_auth_name,
          }));
      model.ExistUserOldModel existUserModel = await model.ExistUserOldModel.fromJson(
        {
          "status": "success",
          "result": response.data,
        },
      );
      snackBar(context: navigatorKey.currentState!.context, message: response.data["message"] ?? "");

      return existUserModel;
    } on DioException catch (e) {
      customPrint("==>> ${e.response?.statusCode} ${e.response?.data}");
      if (e.response != null) {
        if (e.response?.statusCode == 400) {
          List<String> messages = [];
          e.response?.data.forEach((field, messagesList) {
            messages.add('$field: ${messagesList.join(', ')}');
          });
          String errorMessage = messages.join(', ');
          customPrint("errorMessage ===> $errorMessage");
          snackBar(context: navigatorKey.currentState!.context, message: errorMessage);
        } else {
          snackBar(context: navigatorKey.currentState!.context, message: e.response!.data.toString());
        }
      }
      return model.ExistUserOldModel(message: "${e.message}");
    }
  }

  Future<Response?> forgetPassword({required String username}) async {
    Response? response;
    try {
      response = await dio.get(requestOTP, queryParameters: {"username": username});
    } on DioException catch (e) {
      if (e.response != null) {
        snackBar(context: navigatorKey.currentState!.context, message: e.response!.data.toString());
      }
    }
    return response;
  }

  Future<Response?> getUserData() async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    customPrint("map['token'] ${map['token']}");
    Response? response;
    try {
      // response = await dio.get("$getProfile${map['user_id']}",
      response = await dio.get(getProfile, options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
    } on DioException catch (e) {
      if (e.response != null) {
        // snackBar(context: navigatorKey.currentState!.context, message: e.response!.data.toString());
      }
    }
    return response;
  }

  Future<Response?> editUserData(
      {required String username,
      required String phone_no,
      required String cCode,
      required String email,
      String? userId}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    Response? response;
    try {
      response = await dio.patch("$updateProfile${userId ?? map['user_id']}",
          data: jsonEncode({"name": username, "mobile": phone_no, "cCode": cCode, "email": email}),
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
      customPrint("object0");
      customPrint("response =========${response.data}");
    } on DioException catch (e) {
      if (e.response != null) {
        customPrint("response =========${e.response?.data}");
        snackBar(context: navigatorKey.currentState!.context, message: "${e.response?.statusMessage}");
      }
    }
    return response;
  }

  /// OLD APIs
  // Future<Response?> editUserDataOld(
  //     {required String username,
  //     required String phone_no,
  //     required String city,
  //     required String cCode,
  //     required String email,
  //     required String country,
  //     String? userId}) async {
  //   Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
  //   String fcmToken = await NotificationHelper.getFcmToken();
  //   Response? response;
  //   try {
  //     response = await dio.patch("$updateProfile${userId ?? map['user_id']}",
  //         data: jsonEncode({
  //           "username": username,
  //           "phone_no": phone_no,
  //           "city": city,
  //           "country": country,
  //           "cCode": cCode,
  //           "email": email,
  //           "fcmtoken": fcmToken
  //         }),
  //         options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
  //     customPrint("object0");
  //     customPrint("response =========${response.data}");
  //   } on DioException catch (e) {
  //     if (e.response != null) {
  //       customPrint("response =========${e.response?.data}");
  //       snackBar(context: navigatorKey.currentState!.context, message: "${e.response?.statusMessage}");
  //     }
  //   }
  //   return response;
  // }

  Future<GetAllPlanModel?> getAllPlan() async {
    try {
      var response = await dio.get(allPlans);
      customPrint("${response.data}");
      GetAllPlanModel getAllPlanModel = GetAllPlanModel.fromJson(response.data);
      // return response.data;
      return getAllPlanModel;
    } on DioException catch (e) {
      // return GetAllPlanModel(status: "Something Went Wrong");
      return null;
    }
  }

  Future<Response?> getMyReport() async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    Response? response;
    try {
      response = await dio.get(myReport,
          // queryParameters: {"username": map['user_name']},
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
    } on DioException catch (e) {
      if (e.response != null) {
        snackBar(context: navigatorKey.currentState!.context, message: "Something Went Wrong");
      }
    }
    return response;
  }

  Future<Response?> createTicket({required String subject, required String issue, required File fileImage}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    Response? response;
    Map<String, dynamic> mapData = {};
    try {
      if (fileImage.path.isNotEmpty) {
        var file = await MultipartFile.fromFile(
          fileImage.path,
          filename: fileImage.path,
        );
        mapData = {"name": subject, "description": issue, "image": file};
      }
      response = await dio.post(createTickets,
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}), data: FormData.fromMap(mapData));
    } on DioException catch (e) {
      if (e.response != null) {
        if (e.response?.statusCode == 401) {
          snackBar(context: navigatorKey.currentState!.context, message: "${e.response?.data['detail']}");
        } else {
          snackBar(context: navigatorKey.currentState!.context, message: "Something Went Wrong");
        }
      }
    }
    return response;
  }

  Future<List<GetTicketModel>> getTicket() async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    List<GetTicketModel> list = [];
    try {
      var response = await dio.get(getTicketByUser,
          queryParameters: {"username": map['user_name']},
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
      customPrint("response : ======$response==");
      if (response.statusCode == 200) {
        list = List<GetTicketModel>.from(response.data.map((ticketData) => GetTicketModel.fromJson(ticketData)));
      }
    } on DioException catch (e) {
      if (e.response != null) {
        if (e.response?.statusCode == 401) {
          snackBar(context: navigatorKey.currentState!.context, message: "${e.response?.data['detail']}");
        } else {
          snackBar(context: navigatorKey.currentState!.context, message: "Something Went Wrong");
        }
      }
    }
    return list;
  }

  Future<WaveUploadModel> uploadWave({required String wavPath}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    customPrint("wavPath $wavPath");
    try {
      var file = await MultipartFile.fromFile(wavPath, filename: wavPath, contentType: MediaType.parse('audio/wave'));
      var a = {
        "uploaded_by": map['user_id'],
      };
      customPrint("file ${file.length}");
      customPrint("file ${file.length / (1024 * 1024)}");
      customPrint("file ${file.filename}");
      customPrint("file ${file.contentType}");
      customPrint("file ${file}");
      var formData = FormData.fromMap(a);
      formData.files.add(MapEntry('wavFile', file));
      customPrint("formData ${formData}");
      customPrint("formData ${formData.files}");
      customPrint("formData ${formData.fields}");
      customPrint("formData ${map['token']}");
      var response = await dio.post(waveFileUpload,
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}), data: formData);
      customPrint("wav Data response : $response");
      customPrint("wav Data response : ${response.data}");
      WaveUploadModel waveUploadModel = WaveUploadModel.fromJson(response.data);
      print("waveUploadModel ${waveUploadModel}");
      return waveUploadModel;
    } on DioException catch (e) {
      if (e.response?.statusCode == 402) {
        return WaveUploadModel(message: "${e.response?.data['message']}");
      }

      return WaveUploadModel(message: "${e.response?.data['detail']}");
    }
  }

  // Future<GetReportModel> getReport({required String fileId}) async {
  //   Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
  //   customPrint("Token : ${map['token']}");
  //   int id = int.parse(fileId);
  //   try {
  //     customPrint("fileId :$id");
  //     customPrint("fileId :${dio.options.baseUrl}");
  //     customPrint("fileId :${'$getReportData?file_id=$id'}");
  //     var response = await dio.get(
  //       '$getReportData?file_id=$id',
  //       options: Options(headers: {"Authorization": "Bearer ${map['token']}"}),
  //     );
  //     customPrint('URL : ${response.realUri}');
  //     customPrint("response $response");
  //     GetReportModel getReportModel = GetReportModel.fromJson(response.data);
  //     return getReportModel;
  //   } on DioException catch (e) {
  //     customPrint("Dio Exception : ${e.message}");
  //     return GetReportModel(result: Result(status: e.response?.data['detail']));
  //   }
  // }

  Future<GetReportModel> getReportStatus({required String fileId}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    customPrint("Token : ${map['token']}");
    int id = int.parse(fileId);
    try {
      customPrint("fileId :$id");
      var response = await dio.get(
        '$getReportStatusApi/$id',
        options: Options(headers: {"Authorization": "Bearer ${map['token']}"}),
      );
      customPrint('URL : ${response.realUri}');
      customPrint("response $response");
      GetReportModel getReportModel = GetReportModel.fromJson(response.data);
      return getReportModel;
    } on DioException catch (e) {
      customPrint("Dio Exception : ${e.message}");
      return GetReportModel(data: e.response?.data);
    }
  }

  Future<Response?> getReportUrl({required Map<String, dynamic> data}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    customPrint("Token : ${map['token']}");
    try {
      Response response = await dio.post(
        getReportUrlApi,
        data: data,
        options: Options(headers: {"Authorization": "Bearer ${map['token']}"}),
      );
      customPrint('URL : ${response.realUri}');
      customPrint("response $response");
      return response;
    } on DioException catch (e) {
      customPrint("Dio Exception : ${e.message}");
      return e.response;
    }
  }

  Future<LastReportDetailModel> getLastReportDetail() async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    try {
      var response =
          await dio.get(lastReportDetails, options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));

      customPrint("response ${response}");
      LastReportDetailModel lastReportDetailModel = LastReportDetailModel.fromJson(response.data);
      return lastReportDetailModel;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return LastReportDetailModel(status: "Something Went Wrong");
      } else {
        return LastReportDetailModel(status: "Something Went Wrong");
      }
    }
  }

  Future<InitSubscriptionModel> initSub({required String planId}) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    customPrint("map['token'] ${map['token']}");
    try {
      var response = await dio.post(
        initSubscription,
        options: Options(headers: {"Authorization": "Bearer ${map['token']}"}),
        data: {"planId": planId},
      );
      customPrint("response ${response}");
      InitSubscriptionModel initSubscriptionModel = InitSubscriptionModel.fromJson(response.data);
      customPrint("SubscriptionModel Data : ${initSubscriptionModel.data?.orderId}");
      return initSubscriptionModel;
    } on DioException catch (e) {
      customPrint("SubscriptionModel Error : ${e.message}");
      return InitSubscriptionModel(status: 'Something Went Wrong');
    }
  }

  Future<Response?> finalize(
      {required String razorpay_order_id,
      required String razorpay_payment_id,
      required String razorpay_signature}) async {
    Response? response;
    try {
      Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
      response = await dio.post(finalizePayment,
          data: {
            "razorpay_order_id": razorpay_order_id,
            "razorpay_payment_id": razorpay_payment_id,
            "razorpay_signature": razorpay_signature
          },
          options: Options(headers: {"Authorization": "Bearer ${map['token']}"}));
      customPrint("finalize Data ${response.data}");
    } on DioException catch (e) {
      customPrint("payment error ${e.message}");
      snackBar(context: navigatorKey.currentState!.context, message: "Something Went Wrong");
    }
    return response;
  }

  Future<ExistUserModel> existUser(
      {required String email, required String phoneNumber, required String countryCode, bool isForget = false}) async {
    try {
      var response = await dio.post(exist,
          data: jsonEncode({"email": email, "mobile": phoneNumber, "cCode": countryCode, "isForget": isForget}));
      customPrint("response ========== ${response.data}");
      ExistUserModel signUpModel = ExistUserModel.fromJson(response.data);
      return signUpModel;
    } on DioException catch (e) {
      customPrint("response ==========???? ${e.response?.data}");
      final data = e.response?.data;
      if (data != null) {
        return ExistUserModel(status: "Failed", message: "${data["message"]}");
      }
      return ExistUserModel(status: "Failed", message: "${e.response?.statusMessage}");
    }
  }

  Future<model.GetMeModel> resetPassword({required String id, required String password}) async {
    try {
      customPrint("response ========== ${id}");
      var response = await dio.post(reset, data: jsonEncode({"userId": id, "password": password}));
      customPrint("response ========== ${response.data}");
      model.GetMeModel existUserModel = model.GetMeModel.fromJson(response.data);
      return existUserModel;
    } on DioException catch (e) {
      customPrint("response ========== ${e.response?.data}");
      return model.GetMeModel(status: "Failed", message: "Something Went Wrong");
    }
  }

  Future<Response?> deleteUserAccount() async {
    Response? response;
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    try {
      response = await dio.delete(
        "$deleteUser${map['user_id']}",
        options: Options(headers: {"Authorization": "Bearer ${map['token']}"}),
      );
      customPrint("response.data========>${response.data}");
    } on DioException catch (e) {
      snackBar(context: navigatorKey.currentState!.context, message: "Something Went Wrong");
      customPrint("response ========== ${e.response?.data['success']}");
    }
    return response;
  }

  //

  /// Notify backend of user's intent to purchase a subscription (iOS only)
  Future<void> notifyServerIntent({
    required String productId,
  }) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    try {
      final response = await dio.post(
        subscriptionIntentAPI,
        data: {
          'user_id': map['user_id'],
          'apple_product_id': productId,
        },
        options: Options(
          headers: {
            "Authorization": "Bearer ${map['token']}",
            "Content-Type": "application/json",
          },
        ),
      );
      if (response.statusCode == 200) {
        debugPrint("✅ Subscription intent notified to backend.");
      } else {
        debugPrint("❌ Failed to notify intent: ${response.data}");
      }
    } catch (e) {
      debugPrint("❌ Error in notifyServerIntent: $e");
    }
  }

  /// Send Apple receipt to backend for verification and update the user subscription
  Future<void> sendReceiptToBackend({
    required String receiptData,
    required String productId,
  }) async {
    Map<String, dynamic> map = await ShrHelper.shrHelper.getUserData();
    try {
      final response = await dio.post(
        verifySubscriptionAPI,
        data: {
          'receipt_data': receiptData,
          'apple_product_id': productId,
          'user_id': map['user_id'],
        },
        options: Options(
          headers: {
            "Authorization": "Bearer ${map['token']}",
            "Content-Type": "application/json",
          },
        ),
      );
      if (response.statusCode == 200) {
        debugPrint("✅ Subscription verified and updated.");
      } else {
        debugPrint("❌ Failed to verify subscription: ${response.data}");
      }
    } catch (e) {
      debugPrint("❌ Error in sendReceiptToBackend: $e");
    }
  }
}
