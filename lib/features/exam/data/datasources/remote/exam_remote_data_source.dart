import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';
import 'package:exam/features/exam/data/models/response/questions_response.dart';

abstract class ExamRemoteDataSource {
  Future<SubjectsResponse> getAllSubjects();

  Future<ExamsResponse> getExamsOnSubject(String subjectId);

  Future<QuestionsResponse> getQuestionsOnExam(String examId);
}