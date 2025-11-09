import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/data/database/userimagesDAO.dart';
import 'package:card_application/domain/entity/user_data.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/custom_btn_widget.dart';
import 'package:card_application/widgets/home_view_card_widget.dart';
import 'package:card_application/widgets/textfeild_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

class HomepageViewCard extends StatefulWidget {
  int? userId;
  int? id;
  HomepageViewCard([
    this.userId,
    this.id,
  ]);

  @override
  State<HomepageViewCard> createState() => _HomepageViewCardState();
}

class _HomepageViewCardState extends State<HomepageViewCard> {
  TextEditingController fullname_controller = TextEditingController();
  TextEditingController company_controller = TextEditingController();
  TextEditingController jobtitle_controller = TextEditingController();
  TextEditingController website_controller = TextEditingController();
  TextEditingController phone_controller = TextEditingController();
  TextEditingController email_controller = TextEditingController();
  TextEditingController address_controller = TextEditingController();
  TextEditingController notes_controller = TextEditingController();

  late final UserImagesDAO userImagesDAO;
  late final UserDataDAO userDataDAO;

  int? userID;
  String? name;
  String? phone;
  String? email;
  String? address;
  String? cardimage;
  bool isloading = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initializeData();
  }

  void _initializeData() async {
    await _loadUserData();
    await getappdatabase(userID!);
  }

  Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userID = prefs.getInt('userId') ?? 0;
      print(userID.toString() + "print the id ");
    });
  }

  Future<void> getappdatabase(int userId) async {
    final app_database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    userImagesDAO = app_database.userImagesDAO;
    userDataDAO = app_database.userDataDAO;
    final List<UserDataModel> getuserdata =
        await userDataDAO.getUserdataByUserId(userId);
    print(getuserdata);
    if(widget.id==null){

    fullname_controller.text = getuserdata.last.name;
    phone_controller.text = getuserdata.last.phone;
    email_controller.text = getuserdata.last.email;
    address_controller.text = getuserdata.last.address;
    cardimage = getuserdata.last.card_image;

    }else{
    final UserDataModel? get_card_by_id=await userDataDAO.getCardById(widget.id!);
    fullname_controller.text = get_card_by_id!.name;
    phone_controller.text = get_card_by_id.phone;
    email_controller.text = get_card_by_id.email;
    address_controller.text = get_card_by_id.address;
    cardimage = get_card_by_id.card_image;
    }
    await Future.delayed(Duration(seconds: 10));

    setState(() {
      print(cardimage.toString() + "print the images of the images ");
      isloading = false;
    });
  }

  openDialer() async {
    Uri dialnumber = Uri(path: phone_controller.text, scheme: "tel");
    await launchUrl(dialnumber);
  }

  openEmailbox() async {
    Uri sendEmail = Uri(
        path: email_controller.text.trim(),
        scheme: "mailto",
        queryParameters: {
          // "subject":"business card scanner app",
          "body": "Hello ${fullname_controller.text}"
        });
    await launchUrl(sendEmail);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    print(isloading);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
        backgroundColor: CustomColors.primaryColor,
        title: Text(
          Strings.view_card,
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(8.0),
        width: width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                  height: 200,
                  width: double.maxFinite,
                  padding: EdgeInsets.all(5),
                  child: cardimage == null
                      ? Center(
                          child: Text("No Image"),
                        )
                      : isloading
                          ? Shimmer.fromColors(
                              child: Container(
                                  height: 200,
                                  width: double.infinity,
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: Colors.white,
                                  )),
                              baseColor:
                                  const Color.fromARGB(255, 199, 197, 197),
                              highlightColor: Colors.white)
                          : Container(
                              height: 200,
                              width: double.maxFinite,
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: NetworkImage(cardimage!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )),
              SizedBox(
                height: 10,
              ),
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    InkWell(
                      child: ViewCardPageIconContainer(
                        icon: Icons.phone,
                        iconname: Strings.phone,
                      ),
                      onTap: () {
                        openDialer();
                      },
                    ),
                    InkWell(
                      child: ViewCardPageIconContainer(
                        icon: Icons.email,
                        iconname: Strings.email,
                      ),
                      onTap: () {
                        openEmailbox();
                      },
                    ),
                    ViewCardPageIconContainer(
                      icon: Icons.delete,
                      iconname: Strings.delete,
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              BuildTextFeild(
                controller: fullname_controller,
                lable: Strings.full_name,
                prefixicon: Icons.person,
                fullname_feild: "full_name_feild",
              ),
              BuildTextFeild(
                controller: company_controller,
                lable: Strings.company,
                prefixicon: Icons.house_outlined,
              ),
              BuildTextFeild(
                controller: jobtitle_controller,
                lable: Strings.job_title,
                prefixicon: Icons.point_of_sale_outlined,
              ),
              BuildTextFeild(
                controller: website_controller,
                lable: Strings.website,
                prefixicon: Icons.web,
              ),
              BuildTextFeild(
                controller: phone_controller,
                lable: Strings.phone_no,
                prefixicon: Icons.phone,
                keyboardtype: TextInputType.phone,
              ),
              BuildTextFeild(
                controller: email_controller,
                lable: Strings.email,
                prefixicon: Icons.email,
              ),
              BuildTextFeild(
                controller: address_controller,
                lable: Strings.address,
                prefixicon: Icons.location_on,
              ),
              BuildTextFeild(
                controller: notes_controller,
                lable: Strings.notes,
                prefixicon: Icons.notes,
              ),
              SizedBox(
                width: width * 0.41,
                child: CustomButtonWidget(
                  text: Strings.share_btn,
                  btn_color: CustomColors.primaryColor,
                  onPressed: () {},
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
