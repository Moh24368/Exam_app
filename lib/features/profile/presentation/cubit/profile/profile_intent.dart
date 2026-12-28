import 'package:exam/features/profile/domain/entities/profile_entity.dart';

sealed class ProfileIntent {
  const ProfileIntent();
}

class LoadProfileIntent extends ProfileIntent {
  const LoadProfileIntent();
}

class ProfileFormChangedIntent extends ProfileIntent {
  final ProfileEntity draft;

  const ProfileFormChangedIntent(this.draft);
}

class SubmitProfileIntent extends ProfileIntent {
  const SubmitProfileIntent();
}

class LogoutIntent extends ProfileIntent {
  const LogoutIntent();
}
