import 'package:exam/features/profile/data/models/request/change_password_request.dart';
import 'package:exam/features/profile/data/models/request/edit_profile_request.dart';
import 'package:exam/features/profile/data/models/response/change_password_response.dart';
import 'package:exam/features/profile/data/models/response/edit_profile_response.dart';

abstract interface class ProfileRemoteDataSource {
  Future<EditProfileResponse> editProfile(EditProfileRequest request);

  Future<ChangePasswordResponse> changePassword(
    ChangePasswordRequest request,
  );
}