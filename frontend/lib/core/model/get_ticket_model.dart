// To parse this JSON data, do
//
//     final getTicketModel = getTicketModelFromJson(jsonString);

import 'dart:convert';

List<GetTicketModel> getTicketModelFromJson(String str) =>
    List<GetTicketModel>.from(json.decode(str).map((x) => GetTicketModel.fromJson(x)));

String getTicketModelToJson(List<GetTicketModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetTicketModel {
  String? user;
  String? name;
  String? description;
  dynamic image;
  DateTime? raisedAt;
  bool? isActive;
  String? ticketId;

  GetTicketModel({
    this.user,
    this.name,
    this.description,
    this.image,
    this.raisedAt,
    this.isActive,
    this.ticketId,
  });

  factory GetTicketModel.fromJson(Map<String, dynamic> json) => GetTicketModel(
        user: json["user"],
        name: json["name"],
        description: json["description"],
        image: json["image"],
        raisedAt: json["raised_at"] == null ? null : DateTime.parse(json["raised_at"]),
        isActive: json["is_active"],
        ticketId: json["ticket_id"],
      );

  Map<String, dynamic> toJson() => {
        "user": user,
        "name": name,
        "description": description,
        "image": image,
        "raised_at": raisedAt?.toIso8601String(),
        "is_active": isActive,
        "ticket_id": ticketId,
      };
}
