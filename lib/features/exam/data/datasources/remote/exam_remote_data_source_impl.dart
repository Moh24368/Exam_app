import 'package:exam/features/exam/data/datasources/exam_api_client.dart';
import 'package:exam/features/exam/data/datasources/remote/exam_remote_data_source.dart';
import 'package:injectable/injectable.dart';
import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';
import 'package:exam/features/exam/data/models/response/questions_response.dart';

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
  Future<QuestionsResponse> getQuestionsOnExam(String examId) {
    return apiClient.getQuestionsOnExam(examId);
  }
}