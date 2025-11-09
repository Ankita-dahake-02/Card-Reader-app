import 'dart:io';

import 'package:camera/camera.dart';
import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/registeruserDAO.dart';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/navigation_routes.dart';
import 'package:card_application/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'data/database/userimagesDAO.dart';

List<CameraDescription> cameras = [];
 late CameraController cameracontroller;
Future<void> main() async {
   WidgetsFlutterBinding.ensureInitialized();
   Platform.isAndroid?
   await Firebase.initializeApp(
    options: FirebaseOptions(apiKey: "AIzaSyCfJ6Hw4IGMwcXXnPRasRdSX-4AUsj-wsw", appId: "1:784493840436:android:3565264fcbe0e36c8c2261", messagingSenderId: "784493840436", projectId:"cardwhisper-48bcc", storageBucket: 'cardwhisper-48bcc.appspot.com' )
   ):await Firebase.initializeApp();
   final app_database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
   final registerUserDAO=app_database.registerUserDAO;
   final userImagesDAO=app_database.userImagesDAO;
   final userDataDAO=app_database.userDataDAO;
  try {
     cameras = await availableCameras();
  } on CameraException {}
  runApp( MainApp(registerUserDAO: registerUserDAO,userImagesDAO: userImagesDAO,));
}

class MainApp extends StatelessWidget {
  final RegisterUserDAO? registerUserDAO;
  final UserImagesDAO? userImagesDAO;
  final UserDataDAO? userDataDAO;
  const MainApp({this.registerUserDAO,this.userImagesDAO,this.userDataDAO, super.key});
   
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: Routes.getRoutes(),
      home: SplashScreen(),
    );
  }
}
