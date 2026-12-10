sealed class ExamEvent {
  const ExamEvent();
}

class LoadExamEvent extends ExamEvent {
  final String examId;
  final Duration duration;

  const LoadExamEvent({required this.examId, required this.duration});
}

class RetryEvent extends ExamEvent {
  const RetryEvent();
}

class SelectAnswerEvent extends ExamEvent {
  final String answerKey;

  const SelectAnswerEvent(this.answerKey);
}

class NextEvent extends ExamEvent {
  const NextEvent();
}

class BackEvent extends ExamEvent {
  const BackEvent();
}

class SubmitEvent extends ExamEvent {
  const SubmitEvent();
}