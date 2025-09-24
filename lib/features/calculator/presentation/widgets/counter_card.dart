import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/core/utils/app_strings.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'increment_decrement_button.dart';

class CounterCard extends StatelessWidget {
  const CounterCard({
    super.key,
    required this.value,
    required this.cardTitle,
    this.incrementFunction,
    this.decerementFunction,
  });
  final String value;
  final String cardTitle;
  final void Function()? incrementFunction;
  final void Function()? decerementFunction;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(25.r),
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
            cardTitle,
            style: GoogleFonts.roboto(
              color: AppColors.colorABABAB,
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              value,
              style: GoogleFonts.roboto(
                color: AppColors.colorCE9229,
                fontSize: 48.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IncrementDecrementButton(
                icon: Icons.remove_rounded,
                onPressed: decerementFunction,
              ),
              SizedBox(width: 30.w),
              IncrementDecrementButton(
                icon: Icons.add_rounded,
                onPressed: incrementFunction,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
