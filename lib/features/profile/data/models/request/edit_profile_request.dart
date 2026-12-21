import 'package:json_annotation/json_annotation.dart';

part 'edit_profile_request.g.dart';

@JsonSerializable(createFactory: false)
class EditProfileRequest {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;

  const EditProfileRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
  });

  Map<String, dynamic> toJson() => _$EditProfileRequestToJson(this);
}
