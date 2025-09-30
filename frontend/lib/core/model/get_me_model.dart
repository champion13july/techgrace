// To parse this JSON data, do
//
//     final existUserModel = existUserModelFromJson(jsonString);

import 'dart:convert';

import 'package:jv_scan_new/core/export/export.dart';

GetMeModel existUserModelFromJson(String str) => GetMeModel.fromJson(json.decode(str));

String existUserModelToJson(GetMeModel data) => json.encode(data.toJson());

class GetMeModel {
  String? status;
  String? message;
  Data? data;

  GetMeModel({
    this.status,
    this.message,
    this.data,
  });

  factory GetMeModel.fromJson(Map<String, dynamic> json) => GetMeModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  String? token;
  UserModel? user;
  Subscription? subscription;

  Data({
    this.token,
    this.user,
    this.subscription,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        token: json["token"],
        user: json["user"] == null ? null : UserModel.fromJson(json["user"]),
        subscription: json["subscription"] == null ? null : Subscription.fromJson(json["subscription"]),
      );

  Map<String, dynamic> toJson() => {
        "token": token,
        "user": user?.toJson(),
        "subscription": subscription?.toJson(),
      };
}

class Subscription {
  int? subscriptionId;
  String? status;
  int? price;
  int? reportCount;
  DateTime? expiryDate;
  dynamic details;
  int? userId;
  int? planId;
  DateTime? createdAt;
  DateTime? updatedAt;
  PlanResult? plan;

  Subscription({
    this.subscriptionId,
    this.status,
    this.price,
    this.reportCount,
    this.expiryDate,
    this.details,
    this.userId,
    this.planId,
    this.createdAt,
    this.updatedAt,
    this.plan,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        subscriptionId: json["subscriptionId"],
        status: json["status"],
        price: json["price"],
        reportCount: json["reportCount"],
        expiryDate: json["expiryDate"] == null ? null : DateTime.parse(json["expiryDate"]),
        details: json["details"],
        userId: json["userId"],
        planId: json["planId"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        plan: json["plan"] == null ? null : PlanResult.fromJson(json["plan"]),
      );

  Map<String, dynamic> toJson() => {
        "subscriptionId": subscriptionId,
        "status": status,
        "price": price,
        "reportCount": reportCount,
        "expiryDate": expiryDate?.toIso8601String(),
        "details": details,
        "userId": userId,
        "planId": planId,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "plan": plan?.toJson(),
      };
}

class UserModel {
  int? userId;
  String? status;
  String? name;
  String? email;
  String? role;
  String? cCode;
  String? mobile;
  String? fcmToken;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? usedFreeReport;

  UserModel({
    this.userId,
    this.status,
    this.name,
    this.email,
    this.role,
    this.cCode,
    this.mobile,
    this.fcmToken,
    this.createdAt,
    this.updatedAt,
    this.usedFreeReport,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        userId: json["userId"],
        status: json["status"],
        name: json["name"],
        email: json["email"],
        role: json["role"],
        cCode: json["cCode"],
        mobile: json["mobile"],
        fcmToken: json["fcmToken"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        usedFreeReport: json["usedFreeReport"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "status": status,
        "name": name,
        "email": email,
        "role": role,
        "cCode": cCode,
        "mobile": mobile,
        "fcmToken": fcmToken,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "usedFreeReport": usedFreeReport,
      };
}

ExistUserOldModel existUserOldModelFromJson(String str) => ExistUserOldModel.fromJson(json.decode(str));

String existUserOldModelToJson(ExistUserOldModel data) => json.encode(data.toJson());

class ExistUserOldModel {
  String? status;
  String? message;
  ResultExistUserOld? result;

  ExistUserOldModel({
    this.status,
    this.message,
    this.result,
  });

  factory ExistUserOldModel.fromJson(Map<String, dynamic> json) => ExistUserOldModel(
        status: json["status"],
        message: json["message"],
        result: json["result"] == null ? null : ResultExistUserOld.fromJson(json["result"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "result": result?.toJson(),
      };
}

class ResultExistUserOld {
  String? token;
  String? refreshToken;
  String? name;
  String? userName;
  String? email;
  int? userId;
  dynamic lastPaymentDate;

  ResultExistUserOld({
    this.token,
    this.refreshToken,
    this.name,
    this.userName,
    this.email,
    this.userId,
    this.lastPaymentDate,
  });

  factory ResultExistUserOld.fromJson(Map<String, dynamic> json) => ResultExistUserOld(
        token: json["token"],
        refreshToken: json["refresh_token"],
        name: json["name"],
        userName: json["user_name"],
        email: json["email"],
        userId: json["user_id"],
        lastPaymentDate: json["last_payment_date"],
      );

  Map<String, dynamic> toJson() => {
        "token": token,
        "refresh_token": refreshToken,
        "name": name,
        "user_name": userName,
        "email": email,
        "user_id": userId,
        "last_payment_date": lastPaymentDate,
      };
}
