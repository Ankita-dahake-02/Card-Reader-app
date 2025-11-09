
import 'package:card_application/screens/home_page.dart';
import 'package:card_application/screens/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LandingPage extends StatefulWidget {
  @override
  _LandingPageState createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  String _token = "";
  int userId = 0;
  
  String initialRoute = "";

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _token = (prefs.getString('idToken') ?? "");
    userId = (prefs.getInt('userId') ?? 0);

    print('Token for user is: $_token');
    print('The user id is : $userId');

    if (_token == "" && userId ==0) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){return OnBoardingPage();}));
    } else {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){return HomePage();}));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
