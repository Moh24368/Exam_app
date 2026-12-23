import 'package:exam/config/base_response/base_response.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';
import 'package:exam/features/profile/domain/usecases/edit_profile_usecase.dart';
import 'package:exam/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:exam/features/profile/domain/usecases/logout_usecase.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_intent.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ProfileViewModel extends Cubit<ProfileState> {
  final GetProfileUseCase _getProfileUseCase;
  final EditProfileUseCase _editProfileUseCase;
  final LogoutUseCase _logoutUseCase;

  ProfileViewModel(
    this._getProfileUseCase,
    this._editProfileUseCase,
    this._logoutUseCase,
  ) : super(const ProfileState());

  Future<void> doIntent(ProfileIntent intent) async {
    switch (intent) {
      case LoadProfileIntent():
        await _loadProfile();
      case ProfileFormChangedIntent():
        _changeForm(intent.draft);
      case SubmitProfileIntent():
        await _updateProfile();
      case LogoutIntent():
        await _logout();
    }
  }

  Future<void> _loadProfile() async {
    if (state.profileState.isLoading) return;
    emit(
      state.copyWith(
        profileState: const BaseState<ProfileEntity>(isLoading: true),
      ),
    );

    final result = await _getProfileUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<ProfileEntity>(data: result.data),
          ),
        );
      case ErrorBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<ProfileEntity>(errMsg: result.errMessage),
          ),
        );
    }
  }

  void _changeForm(ProfileEntity draft) {
    if (state.isBusy) return;
    emit(
      state.copyWith(
        updateState: const BaseState<ProfileEntity>(),
        draft: draft,
      ),
    );
  }

  Future<void> _updateProfile() async {
    final draft = state.draft;
    if (draft == null || !state.canSubmit) return;
    emit(
      state.copyWith(
        updateState: const BaseState<ProfileEntity>(isLoading: true),
      ),
    );

    final result = await _editProfileUseCase(draft);
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            profileState: BaseState<ProfileEntity>(data: result.data),
            updateState: BaseState<ProfileEntity>(data: result.data),
            draft: result.data,
          ),
        );
      case ErrorBaseResponse<ProfileEntity>():
        emit(
          state.copyWith(
            updateState: BaseState<ProfileEntity>(errMsg: result.errMessage),
          ),
        );
    }
  }

  Future<void> _logout() async {
    if (state.isBusy) return;
    emit(state.copyWith(logoutState: const BaseState<bool>(isLoading: true)));

    final result = await _logoutUseCase();
    if (isClosed) return;

    switch (result) {
      case SuccessBaseResponse<bool>():
        emit(state.copyWith(logoutState: const BaseState<bool>(data: true)));
      case ErrorBaseResponse<bool>():
        emit(
          state.copyWith(
            logoutState: BaseState<bool>(errMsg: result.errMessage),
          ),
        );
    }
  }
}
