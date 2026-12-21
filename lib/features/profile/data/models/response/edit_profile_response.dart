import 'package:exam/features/profile/data/models/response/profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_profile_response.g.dart';

@JsonSerializable(createToJson: false)
class EditProfileResponse {
  final String? message;
  final ProfileModel user;

  const EditProfileResponse({this.message, required this.user});

  factory EditProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$EditProfileResponseFromJson(json);
}
