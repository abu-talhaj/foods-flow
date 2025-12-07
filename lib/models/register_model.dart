// To parse this JSON data, do
//
//     final registerModel = registerModelFromJson(jsonString);

import 'dart:convert';

RegisterModel registerModelFromJson(String str) =>
    RegisterModel.fromJson(json.decode(str));

String registerModelToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {
  String status;
  String message;
  DateTime timestamp;
  Data data;

  RegisterModel({
    required this.status,
    required this.message,
    required this.timestamp,
    required this.data,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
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
  int id;
  String username;
  String email;
  String displayName;
  String firstName;
  String lastName;
  String role;
  String token;

  Data({
    required this.id,
    required this.username,
    required this.email,
    required this.displayName,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    username: json["username"],
    email: json["email"],
    displayName: json["display_name"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    role: json["role"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "username": username,
    "email": email,
    "display_name": displayName,
    "first_name": firstName,
    "last_name": lastName,
    "role": role,
    "token": token,
  };
}
