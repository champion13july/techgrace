// To parse this JSON data, do
//
//     final getAllPlanModel = getAllPlanModelFromJson(jsonString);

import 'dart:convert';

GetAllPlanModel getAllPlanModelFromJson(String str) => GetAllPlanModel.fromJson(json.decode(str));

String getAllPlanModelToJson(GetAllPlanModel data) => json.encode(data.toJson());

class GetAllPlanModel {
  String? status;
  List<PlanResult>? data;

  GetAllPlanModel({
    this.status,
    this.data,
  });

  factory GetAllPlanModel.fromJson(Map<String, dynamic> json) => GetAllPlanModel(
        status: json["status"],
        data: json["data"] == null ? [] : List<PlanResult>.from(json["data"]!.map((x) => PlanResult.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PlanResult {
  int? planId;
  String? title;
  String? status;
  dynamic image;
  String? members;
  int? price;
  int? applePrice;
  int? offerPrice;
  int? days;
  int? reportPerMonth;
  String? planKey;
  String? usage;
  Details? details;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? appleProductId;

  PlanResult({
    this.planId,
    this.title,
    this.status,
    this.image,
    this.members,
    this.price,
    this.applePrice,
    this.offerPrice,
    this.days,
    this.reportPerMonth,
    this.planKey,
    this.usage,
    this.details,
    this.createdAt,
    this.updatedAt,
    this.appleProductId,
  });

  factory PlanResult.fromJson(Map<String, dynamic> json) => PlanResult(
        planId: json["planId"],
        title: json["title"],
        status: json["status"],
        image: json["image"],
        members: json["members"],
        price: json["price"],
        offerPrice: json["offerPrice"],
        days: json["days"],
        reportPerMonth: json["reportPerMonth"],
        planKey: json["plan_key"],
        usage: json["usage"],
        details: json["details"] == null ? null : Details.fromJson(json["details"]),
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),

        /// TODO : Remove static after backend update
        appleProductId: json["apple_product_id"] ?? "bronze_1_month",
        applePrice: json["apple_price"] ?? 5999,
      );

  Map<String, dynamic> toJson() => {
        "planId": planId,
        "title": title,
        "status": status,
        "image": image,
        "members": members,
        "price": price,
        "apple_price": applePrice,
        "offerPrice": offerPrice,
        "days": days,
        "reportPerMonth": reportPerMonth,
        "plan_key": planKey,
        "usage": usage,
        "details": details?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "apple_product_id": appleProductId,
      };
}

class Details {
  String? goal;
  List<dynamic>? goals;
  String? revive;
  String? bonuses;
  String? handholding;
  Prescriptions? prescriptions;
  String? callPrescriptions;
  String? soundPrescriptions;

  Details({
    this.goal,
    this.goals,
    this.revive,
    this.bonuses,
    this.handholding,
    this.prescriptions,
    this.callPrescriptions,
    this.soundPrescriptions,
  });

  factory Details.fromJson(Map<String, dynamic> json) => Details(
        goal: json["goal"],
        goals: json["goals"] == null ? [] : List<dynamic>.from(json["goals"]!.map((x) => x)),
        revive: json["revive"],
        bonuses: json["bonuses"],
        handholding: json["handholding"],
        prescriptions: json["prescriptions"] == null ? null : Prescriptions.fromJson(json["prescriptions"]),
        callPrescriptions: json["call_prescriptions"],
        soundPrescriptions: json["sound_prescriptions"],
      );

  Map<String, dynamic> toJson() => {
        "goal": goal,
        "goals": goals == null ? [] : List<dynamic>.from(goals!.map((x) => x)),
        "revive": revive,
        "bonuses": bonuses,
        "handholding": handholding,
        "prescriptions": prescriptions?.toJson(),
        "call_prescriptions": callPrescriptions,
        "sound_prescriptions": soundPrescriptions,
      };
}

class Prescriptions {
  List<String>? list;
  String? times;

  Prescriptions({
    this.list,
    this.times,
  });

  factory Prescriptions.fromJson(Map<String, dynamic> json) => Prescriptions(
        list: json["list"] == null ? [] : List<String>.from(json["list"]!.map((x) => x)),
        times: json["times"],
      );

  Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x)),
        "times": times,
      };
}
