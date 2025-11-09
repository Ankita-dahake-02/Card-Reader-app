// ignore_for_file: prefer_const_constructors
import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/registeruserDAO.dart';
import 'package:card_application/domain/entity/user_register.dart';
import 'package:card_application/registration/login_page.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final signupkey = GlobalKey<FormState>();
  bool _isShowing = true;
  TextEditingController name_controller = TextEditingController();
  TextEditingController email_controller = TextEditingController();
  TextEditingController mobile_controller = TextEditingController();
  TextEditingController password_controller = TextEditingController();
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
      backgroundColor: CustomColors.primaryColor,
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
            key: signupkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(Strings.login_cap,
                          style: TextStyle(
                              color: CustomColors.primaryColor,
                              fontSize: 20))),
                ),
                SizedBox(height: 10),
                Text(Strings.register,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: CustomColors.primaryColor,
                    )),
                SizedBox(height: 10),
                Text(
                  Strings.signup_label,
                  style: TextStyle(color: CustomColors.grey,fontSize: 16,fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: width*0.91,
                  height: height*0.057,
                  child: RegistrationTextFeild(controller: name_controller, lable: Strings.name, hinttext: Strings.name_label, textfeildtype: 'name',)
                  ),
                SizedBox(height: 20),
                SizedBox(
                  width: width*0.91,
                  height: height*0.057,
                  child: RegistrationTextFeild(controller: email_controller, lable: Strings.mail, hinttext: Strings.mail_label, textfeildtype: 'email',)
                  ),
                SizedBox(height: 20),
                SizedBox(
                  width: width*0.91,
                  height: height*0.057,
                  child: RegistrationTextFeild(controller: mobile_controller, lable: Strings.mobile, hinttext: Strings.mobile_label, textfeildtype: 'mobile',)
                  ),
                SizedBox(height: 20),
                SizedBox(
                  width: width*0.91,
                  height: height*0.057,
                  child: RegistrationTextFeild(controller: password_controller, lable: Strings.passwordHint, hinttext: Strings.password_label,ispassshowing: _isShowing,
                  ontap: () {
                    setState(() {
                      _isShowing=!_isShowing;
                    });
                  }, textfeildtype: 'password',)
                  ),
                SizedBox(height: 30),
                Center(child: SizedBox(
                  width: width*0.77,
                  child: CustomButtonWidget(text: Strings.signup, btn_color: CustomColors.primaryColor, onPressed: (){ontapsignup();}))),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: RichText(text: TextSpan(
                    children: [
                      TextSpan(text: Strings.term_label1,style: TextStyle(color: CustomColors.grey,fontSize: 16)),
                      TextSpan(text: Strings.terms,style: TextStyle(color: CustomColors.primaryColor,fontSize: 16,fontWeight: FontWeight.w500)),
                      TextSpan(text: Strings.term_label2,style: TextStyle(color: CustomColors.grey,fontSize: 16)),
                      TextSpan(text: Strings.privacy,style: TextStyle(color: CustomColors.primaryColor,fontSize: 16,fontWeight: FontWeight.w500)),
                    ]
                  )),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  ontapsignup() async {
    final UserRegistrationModel? existinguser =
        await registerUserDAO.getUserbyPhone(mobile_controller.text);
    if (signupkey.currentState!.validate()) {
      if (name_controller.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter username")));
      } else if (!RegExp(r'^[a-zA-Z\s]+$')
          .hasMatch(name_controller.text.trim())) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter valid name")));
      } else if (email_controller.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter email")));
      } else if (!RegExp(r'^(\w+\.?\w+)@{1}([a-zA-Z]+)\.{1}([a-zA-Z]{2,})$')
          .hasMatch(email_controller.text.trim())) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter valid email id")));
      } else if (mobile_controller.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter mobile number")));
      } else if (!RegExp(r'^\d{10}').hasMatch(mobile_controller.text)) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter valid mobile number")));
      } else if (password_controller.text.trim().isEmpty) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Enter password")));
      } else if (existinguser != null) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("mobile number already exists")));
      } else {
        final userdetails = UserRegistrationModel(
            name: name_controller.text,
            email: email_controller.text,
            phone_no: int.parse(mobile_controller.text),
            password: password_controller.text);
        await registerUserDAO.insertUser(userdetails);
        print(name_controller.text);
        print(email_controller.text);
        print(mobile_controller.text);
        print(password_controller.text);
        print("user created");
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return LoginPage();
        }));
      }
    }
  }

  cleardatabase() async {
    await registerUserDAO.deleteAllUsers();
  }
}
