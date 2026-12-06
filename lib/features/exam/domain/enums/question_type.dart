enum QuestionType {
  singleChoice,
  multipleChoice;

  bool get isMultiple => this == QuestionType.multipleChoice;
}