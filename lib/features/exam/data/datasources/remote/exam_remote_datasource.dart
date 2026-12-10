import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/data/models/response/check_questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/questions_response_model.dart';

abstract interface class ExamRemoteDataSource {
  Future<QuestionsResponseModel> getQuestions(String examId);

  Future<CheckQuestionsResponseModel> checkQuestions(
    CheckQuestionsRequestBody body,
  );
}