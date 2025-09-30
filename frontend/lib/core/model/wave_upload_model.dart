// To parse this JSON data, do
//
//     final waveUploadModel = waveUploadModelFromJson(jsonString);

import 'dart:convert';

WaveUploadModel waveUploadModelFromJson(String str) => WaveUploadModel.fromJson(json.decode(str));

String waveUploadModelToJson(WaveUploadModel data) => json.encode(data.toJson());

class WaveUploadModel {
  String? status;
  String? message;
  Data? data;

  WaveUploadModel({
    this.status,
    this.message,
    this.data,
  });

  factory WaveUploadModel.fromJson(Map<String, dynamic> json) => WaveUploadModel(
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
  String? status;
  dynamic pdfReport;
  dynamic audioReport;
  dynamic remarks;
  int? reportId;
  String? pdfReportStatus;
  String? audioReportStatus;
  int? userId;
  String? audioFile;
  DateTime? updatedAt;
  DateTime? createdAt;

  Data({
    this.status,
    this.pdfReport,
    this.audioReport,
    this.remarks,
    this.reportId,
    this.pdfReportStatus,
    this.audioReportStatus,
    this.userId,
    this.audioFile,
    this.updatedAt,
    this.createdAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    status: json["status"],
    pdfReport: json["pdfReport"],
    audioReport: json["audioReport"],
    remarks: json["remarks"],
    reportId: json["reportId"],
    pdfReportStatus: json["pdfReportStatus"],
    audioReportStatus: json["audioReportStatus"],
    userId: json["userId"],
    audioFile: json["audioFile"],
    updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "pdfReport": pdfReport,
    "audioReport": audioReport,
    "remarks": remarks,
    "reportId": reportId,
    "pdfReportStatus": pdfReportStatus,
    "audioReportStatus": audioReportStatus,
    "userId": userId,
    "audioFile": audioFile,
    "updatedAt": updatedAt?.toIso8601String(),
    "createdAt": createdAt?.toIso8601String(),
  };
}
