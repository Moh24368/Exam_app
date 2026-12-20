import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/domain/repositories/history_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAttemptsUseCase {
  final HistoryRepo _historyRepo;
  GetAttemptsUseCase(this._historyRepo);

  Future<BaseResponse<List<AttemptEntity>>> call() =>
      _historyRepo.getAttempts();
}