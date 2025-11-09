import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/registeruserDAO.dart';
import 'package:card_application/domain/entity/user_register.dart';
import 'package:card_application/landing_page.dart';
import 'package:card_application/registration/forgot_pass.dart';
import 'package:card_application/registration/sign_up_page.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/images.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final loginFormKey = GlobalKey<FormState>();
  bool _isShowing = true;
  TextEditingController phoneNo_controller = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  String? _token;
  late final RegisterUserDAO registerUserDAO;

  @override
  void initState() {
    // TODO: implement initState
    getdatabase();
    super.initState();
  }

  getdatabase() async {
    final app_database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    registerUserDAO = app_database.registerUserDAO;
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        key: _scaffoldKey,
        backgroundColor: CustomColors.primaryColor,
        resizeToAvoidBottomInset: true,
        body: Container(
          width: width,
          height: height,
          margin: EdgeInsets.only(top: 100),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(30),topRight: Radius.circular(30))
        ),
          child: SingleChildScrollView(
            child: Form(
              key: loginFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: width * 0.50,
                    margin:
                        const EdgeInsets.fromLTRB(0.0, 30.0, 0.0, 30.0),
                    child: Column(
                      children: [
                        Image.asset(
                          Images.card,
                          height: 60,
                        ),
                        Text(
                          Strings.appName,
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                      width: width * 0.91,
                      height: height * 0.057,
                      child: RegistrationTextFeild(
                        controller: phoneNo_controller,
                        lable: Strings.mobile,
                        hinttext: Strings.mobile_label,
                        textfeildtype: 'mobile',
                      )),
                  SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                      width: width * 0.91,
                      height: height * 0.057,
                      child: RegistrationTextFeild(
                        controller: passwordController,
                        lable: Strings.passwordHint,
                        hinttext: Strings.password_label,
                        ispassshowing: _isShowing,
                        ontap: () {
                          setState(() {
                            _isShowing = !_isShowing;
                          });
                        },
                        textfeildtype: 'password',
                      )),
                  SizedBox(
                    height: 5.0,
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return ForgotPasswordPage();
                          }));
                      },
                      child: Text(
                        Strings.forgotPass,
                        style:
                            TextStyle(color: CustomColors.primaryColor,fontWeight: FontWeight.w500),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    width: width*0.77,
                    child: CustomButtonWidget(text: "Log In", btn_color: CustomColors.primaryColor, onPressed: (){ontaplogin();})),
                  SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        Strings.no_account,
                        style:
                            TextStyle(fontSize: 17, color: CustomColors.grey),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return SignUpPage();
                          }));
                        },
                        child: Text(
                          Strings.signup,
                          style: TextStyle(
                            fontSize: 17,
                            color: CustomColors.primaryColor,
                            fontWeight: FontWeight.w600
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  ontaplogin() async {
    final UserRegistrationModel? getUserbyPhone =
        await registerUserDAO.getUserbyPhone(
      phoneNo_controller.text,
    );

    if (loginFormKey.currentState!.validate()) {
      if (phoneNo_controller.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter mobile number")));
      } else if (!RegExp(r'^\d{10}').hasMatch(phoneNo_controller.text)) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter valid phone number")));
      } else if (passwordController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter password")));
      } else if (getUserbyPhone == null) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("user not registered")));
      } else if (passwordController.text != getUserbyPhone.password) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("invalid credentials")));
      } else {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        final idToken = await prefs.setString("idToken", getUserbyPhone.email);
        final userId = await prefs.setInt("userId", getUserbyPhone.id!);
        final username = await prefs.setString("username", getUserbyPhone.name);
        final useremail =
            await prefs.setString("useremail", getUserbyPhone.email);
        print("idToken ${idToken}");
        print("userId ${userId}");
        print("username ${username}");
        print("useremail ${useremail}");
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
          return LandingPage();
        }),(route)=>false);
      }
    }
  }
}
