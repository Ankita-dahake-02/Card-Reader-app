
import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/domain/entity/user_data.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/screens/home_view_card.dart';
import 'package:card_application/widgets/home_page_widget.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BottomNavbarHomePage extends StatefulWidget {
  const BottomNavbarHomePage({super.key});

  @override
  State<BottomNavbarHomePage> createState() => _BottomNavbarHomePageState();
}

class _BottomNavbarHomePageState extends State<BottomNavbarHomePage> {
  int? userId;
  late final UserDataDAO userDataDAO;
  List<UserDataModel>? getcards_of_user;
  
  String? shortname;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _initializeData();
  }

  void _initializeData() async {
    await  _loadUserData();
    await getappdatabase(userId!);
    
  }

 Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userId = prefs.getInt('userId') ?? 0;
      print(userId.toString()+"print the id ");
    });
  }

Future<void>getappdatabase(int userId)async{
  final app_database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
   userDataDAO=app_database.userDataDAO;
   getcards_of_user= await userDataDAO.getUserdataByUserId(userId);
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: getcards_of_user==null?
      Center(child: Text("No Cards Found",style: TextStyle(color: CustomColors.grey,fontSize: 18,fontWeight: FontWeight.w700),)):
      ListView.builder(
        itemCount: getcards_of_user!.length,
        itemBuilder: (context, index) {
          final title=getcards_of_user!.elementAt(index).name.toString();
          final name_firsthalf=RegExp(r'\b[a-zA-Z]+\b').firstMatch(getcards_of_user!.elementAt(index).name.toString());
          final name_secondhalf=RegExp(r'\b\s[a-zA-Z]+\b').firstMatch(getcards_of_user!.elementAt(index).name.toString());
          final firstletter=name_firsthalf![0]!.substring(0,1);
          final secondletter=name_secondhalf![0]!.substring(1,2);
          print(firstletter+secondletter);
          final shortname=firstletter+secondletter;
          return
          homepageCardWidget(
          shortname: shortname, 
          title: title, 
          subtitle1: "Michal Hansen", 
          subtitle2: "Solution Manager", 
          ontap: () { 
            final cardid=getcards_of_user!.elementAt(index).id;
            print(cardid);
            Navigator.push(context, MaterialPageRoute(builder: (context){return HomepageViewCard(userId,cardid);})); 
            },);
        },
      ),
    );
  }
}