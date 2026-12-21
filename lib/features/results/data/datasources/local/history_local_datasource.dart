import 'package:exam/features/results/data/models/attempt_hive_model.dart';

abstract interface class HistoryLocalDataSource {
  Future<void> saveAttempt({
    required String userId,
    required AttemptHiveModel attempt,
  });

  Future<List<AttemptHiveModel>> getAttempts(String userId);
}
