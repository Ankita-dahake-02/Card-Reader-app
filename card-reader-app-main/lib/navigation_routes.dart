// ignore_for_file: prefer_const_constructors

import 'package:card_application/landing_page.dart';
import 'package:card_application/registration/login_page.dart';
import 'package:card_application/registration/otp_page.dart';
import 'package:card_application/registration/sign_up_page.dart';
import 'package:card_application/screens/cards_page.dart';
import 'package:card_application/screens/create_card_page.dart';
import 'package:card_application/screens/home_page.dart';
import 'package:card_application/screens/home_view_card.dart';
import 'package:card_application/screens/ml_scanner_page.dart';
import 'package:card_application/screens/onboarding_page.dart';
import 'package:card_application/screens/scan_results.dart';
import 'package:card_application/screens/scanner.dart';
import 'package:card_application/screens/settings.dart';
import 'package:card_application/splash_screen.dart';
import 'package:flutter/material.dart';

class Routes {
  static const String splash = '/splash';
  static const String landing = '/landing';
  static const String signUp = '/signup';
  static const String login = '/login';
  static const String home = '/home';
  static const String otp = '/otp';
  static const String onboard = '/onboard';
  static const String viewcard = '/viewcard';
  static const String scanresults = '/scanresults';
  static const String list_of_cards = '/list_of_cards';
  static const String create_card = '/create_card';
  static const String settings = '/settings';
  static const String scanner = '/scanner';
  static const String mlscanner = '/mlscanner';


  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (context) => SplashScreen(),
      landing: (context) => LandingPage(),
      signUp: (context) => SignUpPage(),
      login: (context) => LoginPage(),
      home: (context) => HomePage(),
      otp: (context) => OtpPage(),
      onboard: (context) => OnBoardingPage(),
      viewcard: (context) => HomepageViewCard(),
      scanresults: (context) => ScanResultsPage(),
      list_of_cards: (context) => CardListPage(),
      create_card: (context) => CreateCardPage(),
      settings: (context) => SettingsPage(),
      scanner: (context) => Scanner(),
        mlscanner: (context) => RecognizePage(),
    };
  }
}
