import 'package:exam/features/results/data/models/exam_attempt_local_model.dart';

abstract interface class HistoryLocalDataSource {
  Future<void> saveAttempt({
    required String userId,
    required ExamAttemptLocalModel attempt,
  });

  Future<List<ExamAttemptLocalModel>> getAttempts(String userId);
}
