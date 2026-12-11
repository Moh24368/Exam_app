import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';

abstract interface class ExamRepo {
  Future<List<SubjectEntity>> getallSubjects();
  Future<List<ExamEntity>> getExamsBySubject(String subjectId);
  Future<List<QuestionEntity>> getQuestionsByExam(String examId);
}