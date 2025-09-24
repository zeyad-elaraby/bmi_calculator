import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/core/utils/app_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PageTitle extends StatelessWidget {
  const PageTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          AppStrings.bmi,
          style: GoogleFonts.roboto(
            fontSize: 32.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.colorFFB534,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          AppStrings.calculator,
          style: GoogleFonts.roboto(
            fontSize: 32.sp,
            fontWeight: FontWeight.w600,

            color: AppColors.color65B741,
          ),
        ),
      ],
    );
  }
}
