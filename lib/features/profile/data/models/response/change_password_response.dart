import 'package:json_annotation/json_annotation.dart';

part 'change_password_response.g.dart';

@JsonSerializable(createToJson: false)
class ChangePasswordResponse {
  final String? message;
  final String token;

  const ChangePasswordResponse({this.message, required this.token});

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordResponseFromJson(json);
}
