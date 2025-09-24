import 'package:flutter/material.dart';

import 'package:flutter_application_1/core/utils/app_colors.dart';

import 'package:flutter_application_1/core/utils/app_strings.dart';
import 'package:flutter_application_1/core/widgets/custom_button.dart';

import 'package:flutter_application_1/features/calculator/presentation/controller/calculator_cubit.dart';

import 'package:flutter_application_1/features/calculator/presentation/controller/calculator_states.dart';

import 'package:flutter_application_1/features/calculator/presentation/widgets/counter_card.dart';
import 'package:flutter_application_1/features/calculator/presentation/widgets/metrics_item.dart';

import 'package:flutter_application_1/features/calculator/presentation/widgets/page_title.dart';
import 'package:flutter_application_1/features/calculator/presentation/widgets/ruler.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:google_fonts/google_fonts.dart';

import '../widgets/bmi_result_dialog.dart';

class CalculateView extends StatelessWidget {
  const CalculateView({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_new_outlined,

              color: AppColors.color65B741,
            ),

            onPressed: () => Navigator.pop(context),
          ),

          title: PageTitle(),
        ),

        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Text(
                  AppStrings.pleaseModifyTheVlues,

                  style: GoogleFonts.roboto(
                    fontSize: 24,

                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 30.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    BlocBuilder<CalculatorCubit, CalculatorStates>(
                      builder: (BuildContext context, CalculatorStates state) {
                        var height = context.read<CalculatorCubit>();

                        return CounterCard(
                          cardTitle: AppStrings.weightKg,

                          value: height.weight.toString(),

                          incrementFunction: () {
                            height.weightIncrement();
                          },

                          decerementFunction: () {
                            height.weightDecrement();
                          },
                        );
                      },
                    ),

                    BlocBuilder<CalculatorCubit, CalculatorStates>(
                      builder: (BuildContext context, CalculatorStates state) {
                        var age = context.read<CalculatorCubit>();

                        return CounterCard(
                          cardTitle: AppStrings.age,

                          value: age.age.toString(),

                          incrementFunction: () {
                            age.ageIncrement();
                          },

                          decerementFunction: () {
                            age.ageDecrement();
                          },
                        );
                      },
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                Ruler(),
                SizedBox(height: 50.h),
                CustomElevatedButton(
                  onPressed: () {
                    final cubit = context.read<CalculatorCubit>();
                    showDialog(
                      context: context,
                      builder: (_) => BlocProvider.value(
                        value: cubit,
                        child: BmiResultDialog(cubit: cubit),
                      ),
                    );
                  },
                  title: AppStrings.calculate,
                ),
                SizedBox(height: 50.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
