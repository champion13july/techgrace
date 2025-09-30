// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  String? token;
  String? refreshToken;
  String? name;
  String? userName;
  String? email;
  int? userId;
  dynamic lastPaymentDate;

  LoginModel({
    this.token,
    this.refreshToken,
    this.name,
    this.userName,
    this.email,
    this.userId,
    this.lastPaymentDate,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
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
