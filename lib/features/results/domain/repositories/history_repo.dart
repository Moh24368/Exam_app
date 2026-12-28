import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';

abstract interface class HistoryRepo {
  Future<BaseResponse<AttemptEntity>> saveAttempt(AttemptEntity attempt);

  Future<BaseResponse<List<AttemptEntity>>> getAttempts();
}