
import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/network/api_constant.dart';
import 'package:exam/features/exam/domain/entities/answer_submission_entity.dart';
import 'package:exam/features/exam/domain/entities/check_questions_parms.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/repositories/exam_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckQuestionsUseCase {
  final ExamRepo _examRepo;

  CheckQuestionsUseCase(this._examRepo);

  Future<BaseResponse<ExamResultEntity>> call(CheckQuestionsParams params) {
    final answers = params.questions.map((question) {
      final selectedAnswers =
          params.selectedAnswers[question.id] ?? const <String>{};

      final orderedAnswers = question.answers
          .where((answer) => selectedAnswers.contains(answer.id))
          .map((answer) => answer.id)
          .toList();

      return AnswerSubmissionEntity(
        questionId: question.id,
        answer: orderedAnswers.isEmpty
            ? ApiConstants.unAnswered
            : orderedAnswers.join(','),
      );
    }).toList();

    return _examRepo.checkQuestions(
      answers: answers,
      timeTaken: params.timeTaken,
    );
  }
}
