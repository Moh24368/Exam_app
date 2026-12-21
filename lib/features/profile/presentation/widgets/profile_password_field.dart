import 'package:exam/core/theme/app_text_style.dart';
import 'package:exam/core/theme/ui_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePasswordField extends StatelessWidget {
  final VoidCallback? onChangePressed;

  const ProfilePasswordField({super.key, required this.onChangePressed});

  static const String _stars = '********';

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: UiStrings.password,
        suffixIcon: TextButton(
          onPressed: onChangePressed,
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            textStyle: AppTextStyle.smallTextButton.copyWith(fontSize: 12.sp),
          ),
          child: const Text(UiStrings.change),
        ),
      ),
      child: Text(
        _stars,
        style: AppTextStyle.bodyStyle.copyWith(fontSize: 14.sp),
      ),
    );
  }
}
