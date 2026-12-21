import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';
import 'package:exam/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileUseCase {
  final ProfileRepo _profileRepo;

  const GetProfileUseCase(this._profileRepo);

  Future<BaseResponse<ProfileEntity>> call() {
    return _profileRepo.getProfile();
  }
}
