import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/core/utils/app_strings.dart';
import 'package:flutter_application_1/core/widgets/custom_button.dart';
import 'package:flutter_application_1/features/calculator/presentation/controller/calculator_cubit.dart';
import 'package:flutter_application_1/features/calculator/presentation/controller/calculator_states.dart';
import 'package:flutter_application_1/features/calculator/presentation/widgets/metrics_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class BmiResultDialog extends StatelessWidget {
  final CalculatorCubit cubit;

  const BmiResultDialog({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    final result = cubit.calculateBMI();

    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 10.w),
      backgroundColor: AppColors.colorf0f8ec,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 30.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppStrings.yourBmi,
              style: GoogleFonts.roboto(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 15.h),
            Text(
              result.bmi.toString(),
              style: GoogleFonts.roboto(
                fontSize: 64.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.color519234,
              ),
            ),
            Text(
              result.category,
              style: GoogleFonts.roboto(
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.colorABABAB,
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 15.w,
              children: [
                MetricsItem(
                  value: result.weight.toString(),
                  metric: AppStrings.weight,
                ),
                MetricsItem(
                  value: result.height.toString(),
                  metric: AppStrings.height,
                ),
                MetricsItem(
                  value: result.age.toString(),
                  metric: AppStrings.age,
                ),
                MetricsItem(value: result.gender, metric: AppStrings.gender),
              ],
            ),
            SizedBox(height: 15.h),
            Text(
              AppStrings.healthyWeightForTheHeight,
              style: GoogleFonts.roboto(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 5.h),
            Text(
              result.healthyWeightRange,
              style: GoogleFonts.roboto(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.color519234,
              ),
            ),
            SizedBox(height: 15.h),
            CustomElevatedButton(
              onPressed: () => Navigator.pop(context),
              title: AppStrings.close,
            ),
          ],
        ),
      ),
    );
  }
}
