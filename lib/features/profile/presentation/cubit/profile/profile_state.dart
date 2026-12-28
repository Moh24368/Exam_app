import 'package:equatable/equatable.dart';
import 'package:exam/config/base_state/base_state.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';

class ProfileState extends Equatable {
  final BaseState<ProfileEntity> profileState;
  final BaseState<ProfileEntity> updateState;
  final BaseState<bool> logoutState;

  final ProfileEntity? draft;

  const ProfileState({
    this.profileState = const BaseState<ProfileEntity>(),
    this.updateState = const BaseState<ProfileEntity>(),
    this.logoutState = const BaseState<bool>(),
    this.draft,
  });

  ProfileEntity? get profile => profileState.data;

  bool get isUpdating => updateState.isLoading;

  bool get isBusy => isUpdating || logoutState.isLoading;

  bool get hasChanges => draft != null && draft != profile;

  bool get canSubmit => hasChanges && !isBusy;

  ProfileState copyWith({
    BaseState<ProfileEntity>? profileState,
    BaseState<ProfileEntity>? updateState,
    BaseState<bool>? logoutState,
    ProfileEntity? draft,
  }) {
    return ProfileState(
      profileState: profileState ?? this.profileState,
      updateState: updateState ?? this.updateState,
      logoutState: logoutState ?? this.logoutState,
      draft: draft ?? this.draft,
    );
  }

  @override
  List<Object?> get props => [profileState, updateState, logoutState, draft];
}
