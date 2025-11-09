import 'package:card_application/registration/otp_page.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    TextEditingController mobile_controller = TextEditingController();
    print(width);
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
              Center(
                  child: Icon(
                Icons.lock,
                size: 100,
                color: CustomColors.grey,
              )),
              Text(
                Strings.forgotPass,
                style: TextStyle(
                    color: CustomColors.primaryColor,
                    fontSize: 30,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                Strings.number_asscociated,
                style: TextStyle(color: CustomColors.grey, fontSize: 17),
              ),
              SizedBox(
                height: 30,
              ),
              RegistrationTextFeild(
                  controller: mobile_controller,
                  lable: Strings.phoneno,
                  hinttext: Strings.enterphoneno,
                  textfeildtype: "mobile"),
              SizedBox(
                height: 30,
              ),
              Center(
                child: SizedBox(
                    width: width*0.77,
                    child: CustomButtonWidget(
                        text: Strings.sendotp,
                        btn_color: CustomColors.primaryColor,
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return OtpPage();
                          }));
                        })),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
