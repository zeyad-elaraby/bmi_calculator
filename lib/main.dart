import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/route_manager.dart/routes.dart';
import 'package:flutter_application_1/features/calculator/presentation/views/home_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/helper/route_manager.dart/route_generator.dart';
import 'features/calculator/presentation/controller/calculator_cubit.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => BlocProvider(
        create: (context) => CalculatorCubit(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.homeView,
          onGenerateRoute: (settings) => onGenerateRoutes(settings),
        ),
      ),
    );
  }
}
