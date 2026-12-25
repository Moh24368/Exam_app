import 'package:exam/features/exam/data/datasources/exam_api_client.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_data_source.dart';
import 'package:exam/features/exam/data/models/request/check_questions_request_body.dart';
import 'package:exam/features/exam/data/models/response/check_questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';
import 'package:exam/features/exam/data/models/response/questions_response_model.dart';
import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExamRemoteDataSource)
class ExamRemoteDataSourceImpl implements ExamRemoteDataSource {
  final ExamApiClient apiClient;

  ExamRemoteDataSourceImpl(this.apiClient);

  @override
  Future<SubjectsResponse> getAllSubjects() {
    return apiClient.getAllSubjects();
  }

  @override
  Future<ExamsResponse> getExamsOnSubject(String subjectId) {
    return apiClient.getExamsOnSubject(subjectId);
  }

  @override
  Future<QuestionsResponseModel> getQuestions(String examId) {
    return apiClient.getQuestions(examId);
  }

  @override
  Future<CheckQuestionsResponseModel> checkQuestions(
    CheckQuestionsRequestBody body,
  ) {
    return apiClient.checkQuestions(body);
  }
}