import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helper/route_manager.dart/routes.dart';
import 'package:flutter_application_1/features/calculator/presentation/views/calculate_view.dart';
import 'package:flutter_application_1/features/calculator/presentation/views/home_view.dart';

Route<dynamic> onGenerateRoutes(RouteSettings settings) {
  switch (settings.name) {
    case AppRoutes.homeView:
      return MaterialPageRoute(builder: (context) => HomeView());
    case AppRoutes.calculateView:
      return MaterialPageRoute(builder: (context) => CalculateView());

    default:
      return MaterialPageRoute(
        builder: (context) =>
            Scaffold(body: Center(child: Text('No Route Found'))),
      );
  }
}
