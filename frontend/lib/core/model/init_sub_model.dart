// To parse this JSON data, do
//
//     final initSubscriptionModel = initSubscriptionModelFromJson(jsonString);

import 'dart:convert';

InitSubscriptionModel initSubscriptionModelFromJson(String str) =>
    InitSubscriptionModel.fromJson(json.decode(str));

String initSubscriptionModelToJson(InitSubscriptionModel data) => json.encode(data.toJson());

class InitSubscriptionModel {
  String? status;
  Data? data;

  InitSubscriptionModel({
    this.status,
    this.data,
  });

  factory InitSubscriptionModel.fromJson(Map<String, dynamic> json) => InitSubscriptionModel(
        status: json["status"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data?.toJson(),
      };
}

class Data {
  String? orderId;

  Data({
    this.orderId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        orderId: json["orderId"],
      );

  Map<String, dynamic> toJson() => {
        "orderId": orderId,
      };
}
