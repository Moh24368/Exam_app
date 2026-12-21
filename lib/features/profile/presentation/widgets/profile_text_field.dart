import 'package:exam/core/theme/app_text_style.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? errorText;
  final String? Function(String?)? validator;
  final VoidCallback? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final bool obscureText;
  final bool readOnly;

  const ProfileTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.errorText,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.obscureText = false,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onChanged: (_) => onChanged?.call(),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      autocorrect: false,
      enableSuggestions: !obscureText,
      readOnly: readOnly,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: AppTextStyle.bodyStyle.copyWith(fontSize: 14.sp),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint ?? label,
        errorText: errorText,
      ),
    );
  }
}
