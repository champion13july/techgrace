// To parse this JSON data, do
//
//     final myReportModel = myReportModelFromJson(jsonString);

import 'dart:convert';

MyReportModel myReportModelFromJson(String str) => MyReportModel.fromJson(json.decode(str));

String myReportModelToJson(MyReportModel data) => json.encode(data.toJson());

class MyReportModel {
  String? status;
  List<Datum>? data;

  MyReportModel({
    this.status,
    this.data,
  });

  factory MyReportModel.fromJson(Map<String, dynamic> json) => MyReportModel(
    status: json["status"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  int? reportId;
  String? status;
  String? audioFile;
  String? pdfReportStatus;
  String? pdfReport;
  String? audioReportStatus;
  dynamic audioReport;
  dynamic remarks;
  int? userId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Datum({
    this.reportId,
    this.status,
    this.audioFile,
    this.pdfReportStatus,
    this.pdfReport,
    this.audioReportStatus,
    this.audioReport,
    this.remarks,
    this.userId,
    this.createdAt,
    this.updatedAt,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    reportId: json["reportId"],
    status: json["status"],
    audioFile: json["audioFile"],
    pdfReportStatus: json["pdfReportStatus"],
    pdfReport: json["pdfReport"],
    audioReportStatus: json["audioReportStatus"],
    audioReport: json["audioReport"],
    remarks: json["remarks"],
    userId: json["userId"],
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
  );

  Map<String, dynamic> toJson() => {
    "reportId": reportId,
    "status": status,
    "audioFile": audioFile,
    "pdfReportStatus": pdfReportStatus,
    "pdfReport": pdfReport,
    "audioReportStatus": audioReportStatus,
    "audioReport": audioReport,
    "remarks": remarks,
    "userId": userId,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
  };
}
