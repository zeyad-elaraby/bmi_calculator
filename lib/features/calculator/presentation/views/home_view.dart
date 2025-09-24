import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/route_manager.dart/routes.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/core/utils/app_strings.dart';
import 'package:flutter_application_1/core/widgets/custom_button.dart';
import 'package:flutter_application_1/features/calculator/presentation/widgets/gender_card.dart';
import 'package:flutter_application_1/features/calculator/presentation/widgets/page_title.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/app_images.dart';
import '../controller/calculator_cubit.dart';
import '../controller/calculator_states.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            top: 44.h,
            start: 16.w,
            end: 10.w,
          ),
          child: BlocBuilder<CalculatorCubit, CalculatorStates>(
            builder: (context, state) {
              var cubit = context.read<CalculatorCubit>();
              return Column(
                children: [
                  PageTitle(),
                  SizedBox(height: 40.h),
    
                  Text(
                    AppStrings.pleaseChooseYourGender,
                    style: GoogleFonts.roboto(
                      fontSize: 24.sp,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30.h),
    
                  GenderCard(
                    isSelected: cubit.selectedGender == "male",
                    isMale: true,
                    cardColor: AppColors.colorF0F8EC,
                    title: AppStrings.male,
                    titleColor: AppColors.color519234,
                    image: Assets.imagesMaleImage,
                    onTap: () {
                      cubit.selectGender("male");
                    },
                  ),
                  SizedBox(height: 20.h),
                  GenderCard(
                    isMale: false,
                    isSelected: cubit.selectedGender == "female",
                    cardColor: AppColors.colorFBF6EE,
                    title: AppStrings.female,
                    titleColor: AppColors.colorCE9229,
                    image: Assets.imagesFemaleImage,
                    onTap: () {
                      cubit.selectGender("female");
                      
                    },
                  ),
                  SizedBox(height: 60.h),
                  CustomElevatedButton(
                    onPressed: cubit.selectedGender != null
                        ? () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.calculateView,
                            );
                          }
                        : null,
    
                    title: AppStrings.continueText,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
