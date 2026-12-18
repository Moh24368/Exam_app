import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/answer_submission_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/entities/subject_entity.dart';

abstract interface class ExamRepo {
  Future<BaseResponse<List<SubjectEntity>>> getAllSubjects();

  Future<BaseResponse<List<ExamEntity>>> getExamsBySubject(String subjectId);

  Future<BaseResponse<List<QuestionEntity>>> getQuestions(String examId);

  Future<BaseResponse<ExamResultEntity>> checkQuestions({
    required List<AnswerSubmissionEntity> answers,
    required Duration timeTaken,
  });
}