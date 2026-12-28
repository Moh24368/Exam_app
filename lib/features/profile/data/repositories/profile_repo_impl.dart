import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/config/storage/auth_session.dart';
import 'package:exam/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:exam/features/profile/data/models/request/change_password_request.dart';
import 'package:exam/features/profile/data/models/request/edit_profile_request.dart';
import 'package:exam/features/profile/domain/entities/change_password_params.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';
import 'package:exam/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRepo)
class ProfileRepoImpl implements ProfileRepo {
  final ProfileRemoteDataSource remoteDataSource;
  final AuthSession authSession;

  ProfileRepoImpl(this.remoteDataSource, this.authSession);

  @override
  Future<BaseResponse<ProfileEntity>> getProfile() {
    return safeApiCall(tag: 'GetProfile', () async {
      final response = await remoteDataSource.getProfile();
      return response.user.toEntity();
    });
  }

  @override
  Future<BaseResponse<ProfileEntity>> editProfile(ProfileEntity profile) {
    return safeApiCall(tag: 'EditProfile', () async {
      final response = await remoteDataSource.editProfile(
        EditProfileRequest(
          firstName: profile.firstName,
          lastName: profile.lastName,
          email: profile.email,
          phone: profile.phone,
        ),
      );
      return response.user.toEntity();
    });
  }

  @override
  Future<BaseResponse<String>> changePassword(ChangePasswordParams params) {
    return safeApiCall(tag: 'ChangePassword', () async {
      final response = await remoteDataSource.changePassword(
        ChangePasswordRequest(
          oldPassword: params.oldPassword,
          password: params.password,
          rePassword: params.rePassword,
        ),
      );
      await authSession.updateToken(response.token);
      return response.message ?? '';
    });
  }

  @override
  Future<BaseResponse<bool>> logout() async {
    await safeApiCall(tag: 'Logout', () => remoteDataSource.logout());

    await authSession.clearToken();
    return SuccessBaseResponse(data: true);
  }
}
