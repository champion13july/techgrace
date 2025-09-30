// To parse this JSON data, do
//
//     final lastReportDetailModel = lastReportDetailModelFromJson(jsonString);

import 'dart:convert';

LastReportDetailModel lastReportDetailModelFromJson(String str) => LastReportDetailModel.fromJson(json.decode(str));

String lastReportDetailModelToJson(LastReportDetailModel data) => json.encode(data.toJson());

class LastReportDetailModel {
  String? status;
  Data? data;

  LastReportDetailModel({
    this.status,
    this.data,
  });

  factory LastReportDetailModel.fromJson(Map<String, dynamic> json) => LastReportDetailModel(
    status: json["status"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data?.toJson(),
  };
}

class Data {
  int? reportId;
  String? status;
  String? audioFile;
  String? pdfReportStatus;
  String? pdfReport;
  String? audioReportStatus;
  String? audioReport;
  dynamic remarks;
  int? userId;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? lastReportDate;
  String? nextReportDate;

  Data({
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
    this.lastReportDate,
    this.nextReportDate,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
    lastReportDate: json["last_report_date"],
    nextReportDate: json["next_report_date"],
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
    "last_report_date": lastReportDate,
    "next_report_date": nextReportDate,
  };
}
