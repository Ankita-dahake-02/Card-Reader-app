import 'package:card_application/data/database/userimagesDAO.dart';
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/images.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/home_view_card_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';

class ScanResultsPage extends StatefulWidget {
  final UserImagesDAO? userImagesDAO;
  const ScanResultsPage([this.userImagesDAO,]);

  @override
  State<ScanResultsPage> createState() => _ScanResultsPageState();
}

class _ScanResultsPageState extends State<ScanResultsPage> {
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
            leading: IconButton(onPressed: (){}, icon: Icon(Icons.menu,color: Colors.white,)),
            backgroundColor: CustomColors.primaryColor,
            title: Text(Strings.scan_results,style: TextStyle(color: Colors.white),),
            actions: [
              IconButton(
                icon: Icon(Icons.add,color: Colors.white,),
                onPressed: () {
            showDialog(context: context, builder: (context){
            return AlertDialog(
              insetPadding: EdgeInsets.only(left: 15,right: 15),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(Strings.add_more_feilds,style: TextStyle(color: CustomColors.primaryColor,fontSize: 25,fontWeight: FontWeight.w700,shadows: [
                          Shadow(color: const Color.fromARGB(255, 90, 88, 88),blurRadius: 5)
                        ]),),
                  IconButton(onPressed: (){Navigator.pop(context);}, icon: Icon(Icons.cancel_outlined))
                  ]
                ),
                actions: [
                  SizedBox(
                    width: width*0.38,
                    child: CustomButtonWidget(text: Strings.ok, btn_color: CustomColors.primaryColor, onPressed: () {  },),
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
              IconButton(
                icon: Icon(Icons.edit,color: Colors.white,),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CardWidget(image: Images.card_2, title: "Lucas James",subtitle1: "ASO Developer",subtitle2: "Spinfluence",),
            // Image.file(File(new_image_path),width: 100,height: 100,),
            SizedBox(height: 10,),
            BuildTextFeild(controller: fullname_controller, lable: Strings.full_name, prefixicon: Icons.person,page: "scan result",fullname_feild: "full_name_feild",),
            BuildTextFeild(controller: company_controller, lable: Strings.company, prefixicon: Icons.house_outlined,page: "scan result",),
            BuildTextFeild(controller: jobtitle_controller, lable: Strings.job_title, prefixicon: Icons.point_of_sale_outlined,page: "scan result",),
            BuildTextFeild(controller: website_controller, lable: Strings.website, prefixicon: Icons.web,page: "scan result",),
            BuildTextFeild(controller: phone_controller, lable: Strings.phone_no, prefixicon: Icons.phone,keyboardtype: TextInputType.phone,page: "scan result",),
            BuildTextFeild(controller: email_controller, lable: Strings.email, prefixicon: Icons.email,page: "scan result",),
            BuildTextFeild(controller: address_controller, lable: Strings.address, prefixicon: Icons.location_on,page: "scan result",),
            BuildTextFeild(controller: notes_controller, lable: Strings.notes, prefixicon: Icons.notes,page: "scan result",),
            SizedBox(height: height*0.11,),
            Container(
              margin: EdgeInsets.only(left: 15,right: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: width*0.45,
                    child: CustomButtonWidget(text: Strings.rescan, btn_color: Colors.grey, onPressed: () {  },),
                    ),
                    SizedBox(width: 10,),
                    SizedBox(
                      width: width*0.45,
                    child: CustomButtonWidget(text: Strings.share_btn, btn_color: CustomColors.primaryColor, onPressed: () {  },),
                    )
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
