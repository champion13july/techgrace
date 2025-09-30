// To parse this JSON data, do
//
//     final existUserModel = existUserModelFromJson(jsonString);

import 'dart:convert';

import 'get_me_model.dart';

ExistUserModel existUserModelFromJson(String str) => ExistUserModel.fromJson(json.decode(str));

String existUserModelToJson(ExistUserModel data) => json.encode(data.toJson());

class ExistUserModel {
  String? status;
  String? message;
  UserModel? result;

  ExistUserModel({
    this.status,
    this.message,
    this.result,
  });

  factory ExistUserModel.fromJson(Map<String, dynamic> json) => ExistUserModel(
        status: json["status"],
        message: json["message"],
        result: json["result"] == null ? null : UserModel.fromJson(json["result"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "result": result?.toJson(),
      };
}
