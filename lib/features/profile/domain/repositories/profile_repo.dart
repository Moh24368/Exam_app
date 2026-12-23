import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/profile/domain/entities/change_password_params.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';

abstract interface class ProfileRepo {

  Future<BaseResponse<ProfileEntity>> getProfile();

  Future<BaseResponse<ProfileEntity>> editProfile(ProfileEntity profile);

  Future<BaseResponse<String>> changePassword(ChangePasswordParams params);

  Future<BaseResponse<bool>> logout();
}
