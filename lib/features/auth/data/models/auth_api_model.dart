import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';

class AuthApiModel {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String gender;
  final String batchId;

  const AuthApiModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.gender,
    required this.batchId,
  });

  factory AuthApiModel.fromJson(Map<String, dynamic> json) => AuthApiModel(
    id: json['id'],
    fullName: json['fullName'],
    email: json['email'],
    phoneNumber: json['phone'],
    gender: json['gender'],
    batchId: json['batchId'],
  );

  // Body sent to POST /auth/register
  static Map<String, dynamic> toJson(AuthEntity user) => {
    'fullName': user.fullName,
    'email': user.email,
    'phone': user.phoneNumber,
    // 'Prefer not to say' -> 'prefer_not_to_say', 'Male' -> 'male'
    'gender': user.gender.toLowerCase().replaceAll(' ', '_'),
    'batchId': user.batchId,
    'password': user.password,
  };

  AuthEntity toEntity() => AuthEntity(
    userId: id,
    fullName: fullName,
    email: email,
    phoneNumber: phoneNumber,
    gender: gender,
    batchId: batchId,
    password: null,
  );
}
