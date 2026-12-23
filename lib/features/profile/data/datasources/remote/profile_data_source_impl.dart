import 'package:exam/features/profile/data/datasources/profile_api_client.dart';
import 'package:exam/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:exam/features/profile/data/models/request/change_password_request.dart';
import 'package:exam/features/profile/data/models/request/edit_profile_request.dart';
import 'package:exam/features/profile/data/models/response/change_password_response.dart';
import 'package:exam/features/profile/data/models/response/edit_profile_response.dart';
import 'package:exam/features/profile/data/models/response/profile_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ProfileApiClient apiClient;

  ProfileRemoteDataSourceImpl(this.apiClient);

  @override
  Future<ProfileResponse> getProfile() {
    return apiClient.getProfile();
  }

  @override
  Future<void> logout() {
    return apiClient.logout();
  }

  @override
  Future<EditProfileResponse> editProfile(EditProfileRequest request) {
    return apiClient.editProfile(request);
  }

  @override
  Future<ChangePasswordResponse> changePassword(
    ChangePasswordRequest request,
  ) {
    return apiClient.changePassword(request);
  }
}
