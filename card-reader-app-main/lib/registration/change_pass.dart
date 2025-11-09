import 'package:card_application/registration/login_page.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  bool _isShowing = true;
  bool _isShowing2 = true;
  TextEditingController password_controller = TextEditingController();
  TextEditingController confirm_pass_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: CustomColors.primaryColor,
      body: Container(
        height: height,
        width: width,
        margin: EdgeInsets.only(top: 100),
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            color: CustomColors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: CustomColors.grey,
                    size: 30,
                  )),
              Text(
                "Set New Password",
                style: TextStyle(
                    color: CustomColors.primaryColor,
                    fontSize: 30,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 40,
              ),
              RegistrationTextFeild(
                controller: password_controller,
                lable: "New Password",
                hinttext: "Enter new password",
                ontap: () {
                  print(_isShowing);
                  setState(() {
                    _isShowing = !_isShowing;
                  });
                  print(_isShowing);
                },
                ispassshowing: _isShowing,
                textfeildtype: "password",
              ),
              SizedBox(
                height: 30,
              ),
              RegistrationTextFeild(
                controller: confirm_pass_controller,
                lable: "Confirm Password",
                hinttext: "Confirm password",
                ontap: () {
                  setState(() {
                    _isShowing2 = !_isShowing2;
                  });
                },
                ispassshowing: _isShowing2,
                textfeildtype: "password",
              ),
              SizedBox(
                height: 30,
              ),
              Center(
                child: SizedBox(
                  width: width*0.77,
                  child: CustomButtonWidget(
                    text: "Reset Password", 
                    btn_color: CustomColors.primaryColor, 
                    onPressed: (){
                      Navigator.pushAndRemoveUntil(context,
                            MaterialPageRoute(builder: (context) {
                          return LoginPage();
                        }),(route)=>false);
                    })),
              )
            ],
          ),
        ),
      ),
    );
  }
}
