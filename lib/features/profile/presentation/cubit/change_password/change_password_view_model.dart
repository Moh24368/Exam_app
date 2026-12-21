import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/profile/domain/entities/change_password_params.dart';
import 'package:exam/features/profile/domain/usecases/change_password_usecase.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_intent.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangePasswordViewModel extends Cubit<ChangePasswordState> {
  final ChangePasswordUseCase _changePasswordUseCase;

  ChangePasswordViewModel(this._changePasswordUseCase)
    : super(const ChangePasswordState());

  Future<void> doIntent(ChangePasswordIntent intent) async {
    switch (intent) {
      case PasswordFormChangedIntent():
        _changeForm(intent.passwords);
      case SubmitPasswordIntent():
        await _changePassword(intent.passwords);
    }
  }

  void _changeForm(ChangePasswordParams passwords) {
    if (state.isLoading) return;
    emit(
      ChangePasswordState(
        isFormComplete:
            passwords.oldPassword.isNotEmpty &&
            passwords.password.isNotEmpty &&
            passwords.rePassword.isNotEmpty,
      ),
    );
  }

  Future<void> _changePassword(ChangePasswordParams passwords) async {
    if (!state.canSubmit) return;
    emit(
      state.copyWith(
        changePasswordState: const BaseState<String>(isLoading: true),
      ),
    );

    final result = await _changePasswordUseCase(passwords);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<String>():
        emit(
          state.copyWith(
            changePasswordState: BaseState<String>(data: result.data),
          ),
        );
      case ErrorBaseResponse<String>():
        final isWrong = result.errMessage.toLowerCase().contains('password');
        emit(
          state.copyWith(
            changePasswordState: isWrong
                ? const BaseState<String>()
                : BaseState<String>(errMsg: result.errMessage),
            isCurrentPasswordWrong: isWrong,
          ),
        );
    }
  }
}
