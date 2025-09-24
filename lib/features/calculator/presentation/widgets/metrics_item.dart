import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MetricsItem extends StatelessWidget {
  const MetricsItem({super.key, required this.value, required this.metric});
  final String value;
  final String metric;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.roboto(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.color519234,
          ),
        ),
        SizedBox(height: 5.h),
        Text(
          metric,
          style: GoogleFonts.roboto(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.colorACACAC,
          ),
        ),
      ],
    );
  }
}
