import 'package:exam/features/exam/data/datasources/remote/exam_remote_datasource.dart';
import 'package:exam/features/exam/data/datasources/exam_api_client.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/data/models/response/check_questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/questions_response_model.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRemoteDataSource)
class ExamRemoteDataSourceImpl implements ExamRemoteDataSource {
  final ExamApiClient _ExamApiClient;

  ExamRemoteDataSourceImpl(this._ExamApiClient);

  @override
  Future<QuestionsResponseModel> getQuestions(String examId) =>
      _ExamApiClient.getQuestions(examId);

  @override
  Future<CheckQuestionsResponseModel> checkQuestions(
    CheckQuestionsRequestBody body,
  ) =>
      _ExamApiClient.checkQuestions(body);
}