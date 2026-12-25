import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/results/domain/entities/attempt_entity.dart';
import 'package:exam/features/results/domain/usecases/get_attempts_usecase.dart';
import 'package:exam/features/results/presentation/cubit/results_event.dart';
import 'package:exam/features/results/presentation/cubit/results_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ResultsViewModel extends Cubit<ResultsState> {
  final GetAttemptsUseCase _getAttemptsUseCase;

  ResultsViewModel(this._getAttemptsUseCase) : super(const ResultsState());

  void doEvent(ResultsEvent event) {
    switch (event) {
      case LoadResultsEvent():
        _load();
    }
  }

  Future<void> _load() async {
    emit(
      state.copyWith(
        attemptsState: const BaseState<List<AttemptEntity>>(isLoading: true),
      ),
    );

    final result = await _getAttemptsUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse(:final data):
        emit(
          state.copyWith(
            attemptsState: BaseState<List<AttemptEntity>>(data: data),
          ),
        );
      case ErrorBaseResponse(:final errMessage):
        emit(
          state.copyWith(
            attemptsState: BaseState<List<AttemptEntity>>(errMsg: errMessage),
          ),
        );
    }
  }
}