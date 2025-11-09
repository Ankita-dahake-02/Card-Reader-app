
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class CreateCardPage extends StatefulWidget {
  const CreateCardPage({super.key});

  @override
  State<CreateCardPage> createState() => _CreateCardPageState();
}

class _CreateCardPageState extends State<CreateCardPage> {
  TextEditingController fullname_controller=TextEditingController();
  TextEditingController company_controller=TextEditingController();
  TextEditingController jobtitle_controller=TextEditingController();
  TextEditingController website_controller=TextEditingController();
  TextEditingController phone_controller=TextEditingController();
  TextEditingController email_controller=TextEditingController();
  TextEditingController address_controller=TextEditingController();
  TextEditingController notes_controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.0),
        child: ClipRRect(
          borderRadius: CustomBorders.bottomCircularBorderRadius1,
          child: AppBar(
            leading: IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
            backgroundColor: CustomColors.primaryColor,
            title: Text(Strings.create,style: TextStyle(color: Colors.white),),
            actions: [
              IconButton(
                icon: Icon(Icons.add,color: Colors.white,),
                onPressed: () {

            showDialog(context: context, builder: (context){
            return AlertDialog(
              insetPadding: EdgeInsets.only(left: 15,right: 15),
              title: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: width*0.2,),
                  Text(Strings.add_more_feilds,style: TextStyle(color: CustomColors.primaryColor,fontSize: 25,fontWeight: FontWeight.w700,shadows: [
                          Shadow(color: const Color.fromARGB(255, 90, 88, 88),blurRadius: 5)
                        ]),),
                  IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.cancel_outlined))
                  ]
                ),
                actions: [
                  SizedBox(
                    width: width*0.38,
                    child: CustomButtonWidget(text: Strings.ok, btn_color: CustomColors.primaryColor, onPressed: () {  },)
                  )
                ],
                actionsAlignment: MainAxisAlignment.center,
              content: Container(
                width: double.maxFinite,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                              AddMorefeildContainer(leading: Icons.person,title: Strings.nickname, ),
                              AddMorefeildContainer(leading: Icons.web,title: Strings.website, ),
                              AddMorefeildContainer(leading: Icons.phone,title: Strings.phone_no, ),
                              AddMorefeildContainer(leading: Icons.email,title: Strings.email, ),
                              AddMorefeildContainer(leading: Icons.location_on,title: Strings.address, ),
                              AddMorefeildContainer(leading: Icons.notes,title: Strings.notes,),
                    ],
                  ),
                )
              ),
            );
          });
                },
              ),
            ],
          ),
        ),
      ),
      body: Container(
        width: width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30,),
              Center(
                child: Container(
                  height: height*0.13,
                  width: width*0.255,
                  decoration: BoxDecoration(
                    border: Border.all(color: CustomColors.primaryColor,width: 3,),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_outlined,color: CustomColors.primaryColor,size: 40,),
                      Text(Strings.add_image,style: TextStyle(color: CustomColors.primaryColor,fontSize: 17,fontWeight: FontWeight.w600),)
                    ],
                  ),
                ),
              ),
              SizedBox(height: height*0.03,),
              BuildTextFeild(controller: fullname_controller, lable: Strings.full_name, prefixicon: Icons.person,fullname_feild: "full_name_feild",),
              BuildTextFeild(controller: company_controller, lable: Strings.company, prefixicon: Icons.house_outlined,),
              BuildTextFeild(controller: jobtitle_controller, lable: Strings.job_title, prefixicon: Icons.point_of_sale_outlined,),
              BuildTextFeild(controller: website_controller, lable: Strings.website, prefixicon: Icons.web,),
              BuildTextFeild(controller: phone_controller, lable: Strings.phone_no, prefixicon: Icons.phone,keyboardtype: TextInputType.phone,),
              BuildTextFeild(controller: email_controller, lable: Strings.email, prefixicon: Icons.email,),
              BuildTextFeild(controller: address_controller, lable: Strings.address, prefixicon: Icons.location_on,),
              BuildTextFeild(controller: notes_controller, lable: Strings.notes, prefixicon: Icons.notes,),
              SizedBox(height: height*0.07,),  
              SizedBox(
              width: width*0.9,
              child:CustomButtonWidget(text: Strings.save, btn_color: CustomColors.primaryColor, onPressed: () {  },)
              )
          
            ],
          ),
        ),
      ),
    );
  }
}