import 'dart:async';

import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/domain/entities/check_questions_parms.dart';
import 'package:exam/features/exam/domain/enums/question_type.dart';
import 'package:exam/features/exam/domain/usecases/check_questions_usecase.dart';
import 'package:exam/features/exam/domain/usecases/get_questaions_usecase.dart';
import 'package:exam/features/exam/presentation/cubit/exam_event.dart';
import 'package:exam/features/exam/presentation/cubit/exam_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ExamViewModel extends Cubit<ExamState> {
  final GetQuestionsUseCase _getQuestionsUseCase;
  final CheckQuestionsUseCase _checkQuestionsUseCase;

  ExamViewModel(this._getQuestionsUseCase, this._checkQuestionsUseCase)
      : super(const ExamState());

  Timer? _timer;
  LoadExamEvent? _lastLoadEvent;
  Duration _examDuration = Duration.zero;
  DateTime _endTime = DateTime.now();

  void doEvent(ExamEvent event) {
    switch (event) {
      case LoadExamEvent():
        _lastLoadEvent = event;
        _load(event);
      case RetryEvent():
        final last = _lastLoadEvent;
        if (last != null) _load(last);
      case SelectAnswerEvent():
        _select(event.answerKey);
      case NextEvent():
        _next();
      case BackEvent():
        _back();
      case SubmitEvent():
        _submit();
    }
  }

  Future<void> _load(LoadExamEvent event) async {
    _examDuration = event.duration;
    emit(state.copyWith(
      status: ExamStatus.loading,
      remaining: _examDuration,
    ));

    final result = await _getQuestionsUseCase(event.examId);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        if (data.isEmpty) {
          emit(state.copyWith(
            status: ExamStatus.failure,
            errMsg: UiStrings.noQuestions,
          ));
          return;
        }
        _endTime = DateTime.now().add(_examDuration);
        emit(state.copyWith(
          status: ExamStatus.inProgress,
          questions: data,
          remaining: _examDuration,
        ));
        _runTimer();
      case ErrorBaseResponse(:final errMessage):
        emit(state.copyWith(status: ExamStatus.failure, errMsg: errMessage));
    }
  }

  void _runTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final left = _endTime.difference(DateTime.now());
      if (left <= Duration.zero) {
        _timer?.cancel();
        emit(state.copyWith(timeUp: true, remaining: Duration.zero));
      } else {
        final seconds = (left.inMilliseconds / 1000).ceil();
        emit(state.copyWith(remaining: Duration(seconds: seconds)));
      }
    });
  }

  void _select(String key) {
    if (!state.canInteract) return;

    final question = state.currentQuestion;
    final current = Set<String>.of(state.selected[question.id] ?? const {});

    switch (question.type) {
      case QuestionType.singleChoice:
        current
          ..clear()
          ..add(key);
      case QuestionType.multipleChoice:
        if (!current.remove(key)) current.add(key);
    }

    emit(state.copyWith(selected: {...state.selected, question.id: current}));
  }

  void _next() {
    if (!state.canInteract) return;
    if (state.isLastQuestion) {
      _submit();
      return;
    }
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }

  void _back() {
    if (!state.canInteract || state.currentIndex == 0) return;
    emit(state.copyWith(currentIndex: state.currentIndex - 1));
  }

  Future<void> _submit() async {
    if (state.status != ExamStatus.inProgress) return;

    _timer?.cancel();
    final timeTaken = _examDuration - state.remaining;
    emit(state.copyWith(status: ExamStatus.submitting));

    final result = await _checkQuestionsUseCase(
      CheckQuestionsParams(
        questions: state.questions,
        selectedAnswers: state.selected,
        timeTaken: timeTaken,
      ),
    );
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        emit(state.copyWith(status: ExamStatus.finished, result: data));
      case ErrorBaseResponse(:final errMessage):
        emit(state.copyWith(
          status: ExamStatus.inProgress,
          errMsg: errMessage,
        ));
        if (!state.timeUp) _runTimer(); 
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}