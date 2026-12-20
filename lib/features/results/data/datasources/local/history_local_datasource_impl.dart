import 'package:exam/features/results/data/datasources/local/history_local_datasource.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HistoryLocalDataSource)
class HistoryLocalDataSourceImpl implements HistoryLocalDataSource {
  static const String _boxName = 'exam_attempts';

  Future<Box<String>> get _box => Hive.openBox<String>(_boxName);

  String _key(String userId, String attemptId) => '$userId:$attemptId';

  @override
  Future<void> saveAttempt({
    required String userId,
    required String attemptId,
    required String json,
  }) async {
    final box = await _box;
    await box.put(_key(userId, attemptId), json);
  }

  @override
  Future<List<String>> getAttempts(String userId) async {
    final box = await _box;
    final prefix = '$userId:';

    return [
      for (final key in box.keys)
        if (key is String && key.startsWith(prefix)) box.get(key)!,
    ];
  }
}