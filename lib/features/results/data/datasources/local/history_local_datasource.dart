abstract interface class HistoryLocalDataSource {
  Future<void> saveAttempt({
    required String userId,
    required String attemptId,
    required String json,
  });

  Future<List<String>> getAttempts(String userId);
}