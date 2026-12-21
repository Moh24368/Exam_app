import 'package:exam/config/validators/validations.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/profile/domain/entities/change_password_params.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_view_model.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_intent.dart';
import 'package:exam/features/profile/presentation/cubit/change_password/change_password_state.dart';
import 'package:exam/features/profile/presentation/widgets/profile_appbar.dart';
import 'package:exam/features/profile/presentation/widgets/profile_text_field.dart';
import 'package:exam/features/profile/presentation/widgets/update_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();

  ChangePasswordParams get _passwords => ChangePasswordParams(
    oldPassword: _current.text,
    password: _new.text,
    rePassword: _confirm.text,
  );

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _onChanged() {
    context.read<ChangePasswordViewModel>().doIntent(
      PasswordFormChangedIntent(_passwords),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<ChangePasswordViewModel>().doIntent(
      SubmitPasswordIntent(_passwords),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChangePasswordViewModel, ChangePasswordState>(
      listenWhen: (previous, current) =>
          previous.changePasswordState != current.changePasswordState,
      listener: (context, state) {
        final result = state.changePasswordState;
        final messenger = ScaffoldMessenger.of(context);
        if (result.errMsg != null) {
          messenger.showSnackBar(SnackBar(content: Text(result.errMsg!)));
        } else if (result.data != null) {
          context.pop();
          messenger.showSnackBar(
            const SnackBar(content: Text(UiStrings.passwordUpdated)),
          );
        }
      },
      builder: (context, state) => PopScope(
        canPop: !state.isLoading,
        child: Scaffold(
          appBar: const ProfileAppBar(title: UiStrings.resetPasswordTitle),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProfileTextField(
                    controller: _current,
                    label: UiStrings.currentPassword,
                    errorText: state.isCurrentPasswordWrong
                        ? UiStrings.invalidPassword
                        : null,
                    obscureText: true,
                    readOnly: state.isLoading,
                    onChanged: _onChanged,
                  ),
                  SizedBox(height: 24.h),
                  ProfileTextField(
                    controller: _new,
                    label: UiStrings.newPasswordLabel,
                    validator: AppValidators.password,
                    obscureText: true,
                    readOnly: state.isLoading,
                    onChanged: _onChanged,
                  ),
                  SizedBox(height: 24.h),
                  ProfileTextField(
                    controller: _confirm,
                    label: UiStrings.confirmPasswordLabel,
                    validator: (value) =>
                        AppValidators.confirmPassword(value, _new.text),
                    obscureText: true,
                    readOnly: state.isLoading,
                    textInputAction: TextInputAction.done,
                    onChanged: _onChanged,
                  ),
                  SizedBox(height: 48.h),
                  UpdateButton(
                    isLoading: state.isLoading,
                    onPressed: state.canSubmit ? _submit : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
