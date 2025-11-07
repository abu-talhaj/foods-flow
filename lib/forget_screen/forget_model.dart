// To parse this JSON data, do
//
//     final forgetModel = forgetModelFromJson(jsonString);

import 'dart:convert';

ForgetModel forgetModelFromJson(String str) => ForgetModel.fromJson(json.decode(str));

String forgetModelToJson(ForgetModel data) => json.encode(data.toJson());

class ForgetModel {
  String status;
  String message;
  DateTime timestamp;
  Data data;

  ForgetModel({
    required this.status,
    required this.message,
    required this.timestamp,
    required this.data,
  });

  factory ForgetModel.fromJson(Map<String, dynamic> json) => ForgetModel(
    status: json["status"],
    message: json["message"],
    timestamp: DateTime.parse(json["timestamp"]),
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "timestamp": timestamp.toIso8601String(),
    "data": data.toJson(),
  };
}

class Data {
  String resetLink;

  Data({
    required this.resetLink,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    resetLink: json["reset_link"],
  );

  Map<String, dynamic> toJson() => {
    "reset_link": resetLink,
  };
}
