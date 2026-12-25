import 'package:exam/features/results/data/datasources/local/history_local_datasource.dart';
import 'package:exam/features/results/data/models/exam_attempt_local_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HistoryLocalDataSource)
class HistoryLocalDataSourceImpl implements HistoryLocalDataSource {
  final Box<ExamAttemptLocalModel> _box;

  HistoryLocalDataSourceImpl(this._box);

  String _key(String userId, String examId) => '$userId:$examId';

  @override
  Future<void> saveAttempt({
    required String userId,
    required ExamAttemptLocalModel attempt,
  }) async {
    await _box.put(_key(userId, attempt.examId), attempt);
  }

  @override
  Future<List<ExamAttemptLocalModel>> getAttempts(String userId) async {
    final prefix = '$userId:';

    return _box.keys
        .whereType<String>()
        .where((key) => key.startsWith(prefix))
        .map(_box.get)
        .whereType<ExamAttemptLocalModel>()
        .toList();
  }
}
