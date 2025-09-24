// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/core/utils/app_colors.dart';
// import 'package:flutter_application_1/core/utils/app_images.dart';
// import 'package:flutter_application_1/core/utils/app_strings.dart'
//     show AppStrings;
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';

// class GenderCard extends StatelessWidget {
//   GenderCard({
//     super.key,
//     required this.cardColor,
//     required this.title,
//     required this.titleColor,
//     required this.image,
//     required this.onTap,
//     this.isMale = false,
//   });
//   final Color cardColor;
//   final String title;
//   final Color titleColor;
//   final String image;
//   final void Function()? onTap;
//   bool isMale;
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(

//           color: cardColor,

//           borderRadius: BorderRadius.circular(30.r),
//         ),
//         child: Padding(
//           padding: EdgeInsetsDirectional.only(
//             start: 50.w,
//             end: 37.14.w,
//             top: 20.h,
//             bottom: 20.h,
//           ),

//           child: Row(
//             children: [
//               Text(
//                 title,
//                 style: GoogleFonts.roboto(
//                   fontSize: 32,
//                   fontWeight: FontWeight.w600,
//                   color: titleColor,
//                 ),
//               ),
//               SizedBox(width: isMale ? 60.w : 25.w),
//               SvgPicture.asset(
//                 image,
//                 height: 140.h,
//                 width: 131.w,
//                 fit: BoxFit.scaleDown,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/utils/app_colors.dart';
import 'package:flutter_application_1/core/utils/app_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({
    super.key,
    required this.cardColor,
    required this.title,
    required this.titleColor,
    required this.image,
    required this.onTap,
    required this.isSelected, // This will come from Cubit
    this.isMale = false,
  });

  final Color cardColor;
  final String title;
  final Color titleColor;
  final String image;
  final void Function()? onTap;
  final bool isSelected; // Controlled by Cubit
  final bool isMale;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(30.r),
          border: isSelected
              ? Border.all(color: AppColors.color65B741, width: 3.w)
              : Border.all(color: Colors.transparent, width: 0),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.color65B741.withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    spreadRadius: 1,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: 50.w,
            end: 37.14.w,
            top: 20.h,
            bottom: 20.h,
          ),
          child: Row(
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.color65B741 : titleColor,
                ),
              ),
              SizedBox(width: isMale ? 60.w : 25.w),
              SvgPicture.asset(
                image,
                height: 140.h,
                width: 131.w,
                fit: BoxFit.scaleDown,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
