import 'user_model.dart';

/// Represents the full response from the login endpoint.
class LoginResponseModel {
  final String accessToken;
  final String refreshToken;
  final UserModel user;

  const LoginResponseModel({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      LoginResponseModel(
        accessToken:  json['access_token']  as String,
        refreshToken: json['refresh_token'] as String,
        user:         UserModel.fromJson(json['user'] as Map<String, dynamic>),
      );
}
