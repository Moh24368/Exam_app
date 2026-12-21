import 'package:exam/features/profile/data/models/response/profile_model.dart';

abstract interface class ProfileLocalDataSource {
  Future<void> saveProfile(ProfileModel profile);

  ProfileModel? getProfile();
}
