import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';
import 'package:exam/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditProfileUseCase {
  final ProfileRepo _profileRepo;

  const EditProfileUseCase(this._profileRepo);

  Future<BaseResponse<ProfileEntity>> call(ProfileEntity profile) {
    return _profileRepo.editProfile(profile);
  }
}
