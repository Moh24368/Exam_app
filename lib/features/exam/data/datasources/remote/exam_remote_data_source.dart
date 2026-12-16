import 'package:exam/features/exam/data/models/response/subjects_response.dart';
import 'package:exam/features/exam/data/models/response/exams_response.dart';

abstract interface class ExamRemoteDataSource {
  Future<SubjectsResponse> getAllSubjects();

  Future<ExamsResponse> getExamsOnSubject(String subjectId);

}