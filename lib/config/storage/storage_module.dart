import 'package:exam/core/constants/database_constants.dart';
import 'package:exam/features/results/data/models/exam_attempt_local_model.dart';
import 'package:hive_ce/hive.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class StorageModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  Future<Box<ExamAttemptLocalModel>> get attemptBox =>
      Hive.openBox<ExamAttemptLocalModel>(DatabaseConstants.examAttemptsBox);
}
