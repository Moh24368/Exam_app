import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class LogoutUseCase {
  final ProfileRepo _profileRepo;

  const LogoutUseCase(this._profileRepo);

  Future<BaseResponse<bool>> call() {
    return _profileRepo.logout();
  }
}
