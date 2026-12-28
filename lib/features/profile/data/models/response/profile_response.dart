import 'package:exam/features/profile/data/models/response/profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'profile_response.g.dart';


@JsonSerializable(createToJson: false)
class ProfileResponse {
  final String? message;
  final ProfileModel user;

  const ProfileResponse({this.message, required this.user});

  factory ProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseFromJson(json);
}
