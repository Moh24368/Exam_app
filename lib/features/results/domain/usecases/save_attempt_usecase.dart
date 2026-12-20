import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/domain/repositories/history_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveAttemptUseCase {
  final HistoryRepo _historyRepo;
  SaveAttemptUseCase(this._historyRepo);

  Future<BaseResponse<AttemptEntity>> call(AttemptEntity attempt) =>
      _historyRepo.saveAttempt(attempt);
}