import 'package:flutter/material.dart';
import 'package:ghoroa_mart/features/auth/presentation/screens/sign_up_screen.dart';
import 'package:ghoroa_mart/features/auth/presentation/screens/splash_screen.dart';

class AppRoutes{
  static Route<dynamic>? OnGenerateRoute(RouteSettings settings){
    late Widget widget;

    switch(settings.name){
      case SplashScreen.name:
      widget=SplashScreen();
      case SignUpScreen.name:
      widget=SignUpScreen();
    }

    return MaterialPageRoute(builder: (_)=>widget);
  } 
}