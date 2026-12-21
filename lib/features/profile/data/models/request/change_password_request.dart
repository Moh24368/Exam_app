import 'package:json_annotation/json_annotation.dart';

part 'change_password_request.g.dart';

@JsonSerializable(createFactory: false)
class ChangePasswordRequest {
  final String oldPassword;
  final String password;
  final String rePassword;

  const ChangePasswordRequest({
    required this.oldPassword,
    required this.password,
    required this.rePassword,
  });

  Map<String, dynamic> toJson() => _$ChangePasswordRequestToJson(this);
}