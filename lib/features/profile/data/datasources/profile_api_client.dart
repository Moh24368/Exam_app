import 'package:dio/dio.dart';
import 'package:exam/config/network/api_constant.dart';
import 'package:exam/features/profile/data/models/request/change_password_request.dart';
import 'package:exam/features/profile/data/models/request/edit_profile_request.dart';
import 'package:exam/features/profile/data/models/response/change_password_response.dart';
import 'package:exam/features/profile/data/models/response/edit_profile_response.dart';
import 'package:exam/features/profile/data/models/response/profile_response.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_api_client.g.dart';

@lazySingleton
@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ProfileApiClient {
  @factoryMethod
  factory ProfileApiClient(Dio dio) = _ProfileApiClient;

  @GET(ApiConstants.profileData)
  Future<ProfileResponse> getProfile();

  @GET(ApiConstants.logout)
  Future<void> logout();

  @PUT(ApiConstants.editProfile)
  Future<EditProfileResponse> editProfile(
    @Body() EditProfileRequest request,
  );

  @PATCH(ApiConstants.changePassword)
  Future<ChangePasswordResponse> changePassword(
    @Body() ChangePasswordRequest request,
  );
}
