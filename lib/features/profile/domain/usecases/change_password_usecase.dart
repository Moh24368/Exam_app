import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/profile/domain/entities/change_password_params.dart';
import 'package:exam/features/profile/domain/repositories/profile_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordUseCase {
  final ProfileRepo _profileRepo;

  const ChangePasswordUseCase(this._profileRepo);

  Future<BaseResponse<String>> call(ChangePasswordParams params) {
    return _profileRepo.changePassword(params);
  }
}
