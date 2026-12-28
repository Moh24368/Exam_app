import 'package:exam/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';


class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircleAvatar(
        radius: 42.r,
        backgroundColor: AppColors.blue10,
        child: Icon(Icons.person, size: 44.r, color: AppColors.blue),
      ),
    );
  }
}
