import 'package:equatable/equatable.dart';
import 'package:exam/config/base_state/base_state.dart';


class ChangePasswordState extends Equatable {
  final BaseState<String> changePasswordState;
  final bool isFormComplete;

  final bool isCurrentPasswordWrong;

  const ChangePasswordState({
    this.changePasswordState = const BaseState<String>(),
    this.isFormComplete = false,
    this.isCurrentPasswordWrong = false,
  });

  bool get isLoading => changePasswordState.isLoading;

  bool get canSubmit => isFormComplete && !isLoading && !isCurrentPasswordWrong;

  ChangePasswordState copyWith({
    BaseState<String>? changePasswordState,
    bool? isFormComplete,
    bool? isCurrentPasswordWrong,
  }) {
    return ChangePasswordState(
      changePasswordState: changePasswordState ?? this.changePasswordState,
      isFormComplete: isFormComplete ?? this.isFormComplete,
      isCurrentPasswordWrong:
          isCurrentPasswordWrong ?? this.isCurrentPasswordWrong,
    );
  }

  @override
  List<Object?> get props => [
    changePasswordState,
    isFormComplete,
    isCurrentPasswordWrong,
  ];
}
