import 'package:exam/features/profile/domain/entities/change_password_params.dart';

sealed class ChangePasswordIntent {
  const ChangePasswordIntent();
}

class PasswordFormChangedIntent extends ChangePasswordIntent {
  final ChangePasswordParams passwords;

  const PasswordFormChangedIntent(this.passwords);
}

class SubmitPasswordIntent extends ChangePasswordIntent {
  final ChangePasswordParams passwords;

  const SubmitPasswordIntent(this.passwords);
}
