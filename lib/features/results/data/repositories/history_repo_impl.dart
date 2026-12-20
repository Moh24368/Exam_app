import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_response/safe_api_call.dart';
import 'package:exam/config/storage/auth_session.dart';
import 'package:exam/core/utils/jwt_utils.dart';
import 'package:exam/features/results/data/datasources/local/history_local_datasource.dart';
import 'package:exam/features/results/data/mappers/attempt_mapper.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/domain/repositories/history_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HistoryRepo)
class HistoryRepoImpl implements HistoryRepo {
  final HistoryLocalDataSource _localDataSource;
  final AuthSession _authSession;

  HistoryRepoImpl(this._localDataSource, this._authSession);

  Future<String> _requireUserId() async {
    final token = await _authSession.getToken();
    final userId = token == null ? null : userIdFromToken(token);
    if (userId == null) throw StateError('No logged-in user');
    return userId;
  }

  @override
  Future<BaseResponse<AttemptEntity>> saveAttempt(AttemptEntity attempt) {
    return safeApiCall(tag: 'SaveAttempt', () async {
      final userId = await _requireUserId();
      await _localDataSource.saveAttempt(
        userId: userId,
        attemptId: attempt.id,
        json: AttemptMapper.encode(attempt),
      );
      return attempt;
    });
  }

  @override
  Future<BaseResponse<List<AttemptEntity>>> getAttempts() {
    return safeApiCall(tag: 'GetAttempts', () async {
      final userId = await _requireUserId();
      final rawAttempts = await _localDataSource.getAttempts(userId);

      final attempts = <AttemptEntity>[];
      for (final raw in rawAttempts) {
        debugPrint('attempts raw=${rawAttempts.length} decoded=${attempts.length}');
        try {
          attempts.add(AttemptMapper.decode(raw));
        } catch (_) {
          continue;
        }
      }

      attempts.sort((a, b) => b.finishedAt.compareTo(a.finishedAt));
      return attempts;
    });
  }
}