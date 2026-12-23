import 'package:exam/config/routes/page_routes_name.dart';
import 'package:exam/config/validators/validations.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:exam/features/exam/presentation/explore/widgets/error_view.dart';
import 'package:exam/features/profile/domain/entities/profile_entity.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_view_model.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_intent.dart';
import 'package:exam/features/profile/presentation/cubit/profile/profile_state.dart';
import 'package:exam/features/profile/presentation/widgets/profile_appbar.dart';
import 'package:exam/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:exam/features/profile/presentation/widgets/profile_password_field.dart';
import 'package:exam/features/profile/presentation/widgets/profile_text_field.dart';
import 'package:exam/features/profile/presentation/widgets/update_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileViewModel, ProfileState>(
      listenWhen: (previous, current) =>
          previous.logoutState != current.logoutState,
      listener: (context, state) {
        final logoutState = state.logoutState;
        if (logoutState.data == true) {
          context.goNamed(PageRoutesName.login);
        } else if (logoutState.errMsg != null) {
          _showMessage(context, logoutState.errMsg!);
        }
      },
      child: Scaffold(
        appBar: const ProfileAppBar(
          title: UiStrings.profileTab,
          showBack: false,
          actions: [_LogoutButton()],
        ),
        body: BlocBuilder<ProfileViewModel, ProfileState>(
          buildWhen: (previous, current) =>
              previous.profileState != current.profileState,
          builder: (context, state) {
            final profile = state.profile;
            if (profile != null) return _ProfileForm(profile: profile);

            final errMsg = state.profileState.errMsg;
            if (errMsg != null) {
              return ErrorView(
                message: errMsg,
                onRetry: () => context.read<ProfileViewModel>().doIntent(
                  const LoadProfileIntent(),
                ),
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
      ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    final isBusy = context.select(
      (ProfileViewModel viewModel) => viewModel.state.isBusy,
    );

    return Padding(
      padding: EdgeInsets.only(right: 8.w),
      child: IconButton(
        tooltip: UiStrings.logout,
        icon: Icon(Icons.logout, size: 22.r),
        onPressed: isBusy ? null : () => _confirmLogout(context),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(UiStrings.logoutTitle),
        content: const Text(UiStrings.logoutMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(UiStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(UiStrings.logout),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    context.read<ProfileViewModel>().doIntent(const LogoutIntent());
  }
}

class _ProfileForm extends StatefulWidget {
  final ProfileEntity profile;

  const _ProfileForm({required this.profile});

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  @override
  void initState() {
    super.initState();
    _showSavedValues(widget.profile);
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _showSavedValues(ProfileEntity profile) {
    _firstName.text = profile.firstName;
    _lastName.text = profile.lastName;
    _email.text = profile.email;
    _phone.text = profile.phone;
  }

  void _onChanged() {
    context.read<ProfileViewModel>().doIntent(
      ProfileFormChangedIntent(
        ProfileEntity(
          id: widget.profile.id,
          firstName: _firstName.text.trim(),
          lastName: _lastName.text.trim(),
          email: _email.text.trim(),
          phone: _phone.text.trim(),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<ProfileViewModel>().doIntent(const SubmitProfileIntent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileViewModel, ProfileState>(
      listenWhen: (previous, current) =>
          previous.updateState != current.updateState,
      listener: (context, state) {
        final updateState = state.updateState;
        if (updateState.errMsg != null) {
          _showMessage(context, updateState.errMsg!);
        } else if (updateState.data != null) {
          _showSavedValues(updateState.data!);
          _showMessage(context, UiStrings.profileUpdated);
        }
      },
      builder: (context, state) => Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ProfileAvatar(),
              SizedBox(height: 24.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ProfileTextField(
                      controller: _firstName,
                      label: UiStrings.firstName,
                      validator: AppValidators.firstName,
                      readOnly: state.isBusy,
                      onChanged: _onChanged,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: ProfileTextField(
                      controller: _lastName,
                      label: UiStrings.lastName,
                      validator: AppValidators.lastName,
                      readOnly: state.isBusy,
                      onChanged: _onChanged,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              ProfileTextField(
                controller: _email,
                label: UiStrings.email,
                validator: AppValidators.email,
                keyboardType: TextInputType.emailAddress,
                readOnly: state.isBusy,
                onChanged: _onChanged,
              ),
              SizedBox(height: 24.h),
              ProfilePasswordField(
                onChangePressed: state.isBusy
                    ? null
                    : () => context.pushNamed(PageRoutesName.changePassword),
              ),
              SizedBox(height: 24.h),
              ProfileTextField(
                controller: _phone,
                label: UiStrings.phoneNumber,
                validator: AppValidators.phone,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                readOnly: state.isBusy,
                onChanged: _onChanged,
              ),
              SizedBox(height: 48.h),
              UpdateButton(
                isLoading: state.isUpdating,
                onPressed: state.canSubmit ? _submit : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
