import 'dart:convert';

import 'package:exam/config/storage/shared_preferences.dart';
import 'package:exam/features/profile/data/datasources/local/profile_local_data_source.dart';
import 'package:exam/features/profile/data/models/response/profile_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ProfileLocalDataSource)
class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final SharedPreferencesHelper sharedPreferences;

  ProfileLocalDataSourceImpl(this.sharedPreferences);

  static const String _profileKey = 'saved_profile';

  @override
  Future<void> saveProfile(ProfileModel profile) {
    return sharedPreferences.saveString(
      _profileKey,
      jsonEncode(profile.toJson()),
    );
  }

  @override
  ProfileModel? getProfile() {
    final json = sharedPreferences.getString(_profileKey);
    if (json == null) return null;
    return ProfileModel.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }
}
