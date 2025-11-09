
import 'package:card_application/registration/change_pass.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    OtpFieldController otp_field_controller = OtpFieldController();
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
              Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.mobile_screen_share,
                    size: 200,
                    color: CustomColors.grey,
                  ),
                  Text(
                    Strings.phone_verification,
                    style: TextStyle(
                        color: CustomColors.primaryColor,
                        fontSize: 30,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                Strings.number_asscociated,
                style: TextStyle(color: CustomColors.grey, fontSize: 17,fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 20,
              ),
              OTPTextField(
                controller: otp_field_controller,
                length: 6,
                width: width,
                fieldWidth: 50,
                fieldStyle: FieldStyle.box,
                otpFieldStyle:
                    OtpFieldStyle(focusBorderColor: CustomColors.primaryColor),
                outlineBorderRadius: 15,
              ),
              SizedBox(
                height: 30,
              ),
              Center(
                  child: SizedBox(
                width: width*0.77,
                child: CustomButtonWidget(
                    text: Strings.verify_otp,
                    btn_color: CustomColors.primaryColor,
                    onPressed: () {
                      Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return ChangePasswordPage();
                        }));
                    }),
              )),
              SizedBox(
                height: 20,
              ),
              Center(
                child: RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: Strings.recieve_otp,
                      style: TextStyle(color: CustomColors.grey,fontSize: 17,fontWeight: FontWeight.w500)),
                  TextSpan(
                      text: Strings.resend,
                      style: TextStyle(color: CustomColors.primaryColor,fontSize: 17,fontWeight: FontWeight.w500)),
                ])),
              )
            ],
          ),
        ),
      ),
    );
  }
}
