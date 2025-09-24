import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/features/calculator/presentation/controller/calculator_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controller/calculator_cubit.dart';

class Ruler extends StatelessWidget {
  const Ruler({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CalculatorCubit, CalculatorStates>(
      builder: (BuildContext context, CalculatorStates state) {
        var cubit = context.read<CalculatorCubit>();

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 25.h),

          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),

                blurRadius: 4,

                spreadRadius: 1,

                offset: const Offset(0, 2),
              ),
            ],

            borderRadius: BorderRadius.circular(30.r),

            color: AppColors.colorfbf6ee,
          ),

          child: Column(
            children: [
              Text(
                "height (cm)",

                style: GoogleFonts.roboto(
                  fontSize: 16.sp,

                  color: AppColors.colorACACAC,

                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 15.h),

              Text(
                cubit.height.toInt().toString(),

                style: GoogleFonts.roboto(
                  fontSize: 48.sp,

                  color: AppColors.colorce922a,

                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 15.h),

              RulerPicker(
                rulerBackgroundColor: AppColors.colorfbf6ee,

                controller: cubit.rulerPickerController!,

                onBuildRulerScaleText: (index, value) {
                  print('Building scale: index=$index, value=$value');

                  return value.toInt().toString();
                },

                ranges: cubit.ranges,

                scaleLineStyleList: const [
                  ScaleLineStyle(
                    color: Colors.grey,

                    width: 1.5,

                    height: 30,

                    scale: 0,
                  ),

                  ScaleLineStyle(
                    color: Colors.grey,

                    width: 1,

                    height: 25,

                    scale: 5,
                  ),

                  ScaleLineStyle(
                    color: Colors.grey,

                    width: 1,

                    height: 15,

                    scale: -1,
                  ),
                ],

                onValueChanged: (value) {
                  cubit.updateHeight(value.toInt());
                },

                width: 310.w,

                height: 70.h,

                rulerMarginTop: 10.h,
              ),
            ],
          ),
        );
      },
    );
  }
}
