import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';

class GetQuestionOnExamUsecase {
  final ExamRepo examRepo;

  GetQuestionOnExamUsecase(this.examRepo);

  Future<List<QuestionEntity>> call(String examId) {
    return examRepo.getQuestionsByExam(examId);
  }
  
}