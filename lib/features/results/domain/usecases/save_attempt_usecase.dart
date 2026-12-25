import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/features/exam/domain/entities/exam_info_entity.dart';
import 'package:exam/features/exam/domain/entities/exam_result_entity.dart';
import 'package:exam/features/exam/domain/entities/question_entity.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/domain/repositories/history_repo.dart';
import 'package:injectable/injectable.dart';

@injectable
class SaveAttemptUseCase {
  final HistoryRepo _historyRepo;

  SaveAttemptUseCase(this._historyRepo);

  Future<BaseResponse<AttemptEntity>> call({
    required String examId,
    required ExamInfoEntity examInfo,
    required Duration examDuration,
    required Duration timeTaken,
    required List<QuestionEntity> questions,
    required ExamResultEntity result,
  }) {
    final finishedAt = DateTime.now();

    final attempt = AttemptEntity(
      id: finishedAt.microsecondsSinceEpoch.toString(),
      examId: examId,
      examTitle: examInfo.title,
      subjectName: examInfo.subjectName,
      subjectIconUrl: examInfo.subjectIconUrl,
      examDuration: examDuration,
      timeTaken: timeTaken,
      finishedAt: finishedAt,
      questions: questions,
      result: result,
    );

    return _historyRepo.saveAttempt(attempt);
  }
}