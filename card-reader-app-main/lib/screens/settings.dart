
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/widgets/drawer_item.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height*0.2),
        child: ClipRRect(
          borderRadius: CustomBorders.bottomCircularBorderRadius1,
          child: AppBar(
            leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
            backgroundColor: CustomColors.primaryColor,
            title: Text(Strings.settings,style: TextStyle(color: Colors.white),),
            actions: [
              IconButton(
                icon: Icon(Icons.add,color: Colors.white,),
                onPressed: () {},
              ),
            ],
            bottom: PreferredSize(preferredSize: Size.fromHeight(height*0.26), 
            child: Container(
              margin: EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  SizedBox(width: 20,),
                  Container(
                  height: height*0.1,
                  width: width*0.2,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey,width: 3,),
                    borderRadius: BorderRadius.circular(8)
                  ),
                  child: Center(child: Text(Strings.logo,style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.w500),)),
                ),
                SizedBox(width: 5,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(Strings.business,style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.w600),),
                    Text(Strings.version,style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w400)),
                  ],
                )
                ],
              ),
            ) 
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          DrawerItem(icon: Icons.card_membership, text: Strings.premium, onTap: () {  },),
          DrawerItem(icon: Icons.favorite, text: Strings.favourite, onTap: () {  },),
          DrawerItem(icon: Icons.backup, text: Strings.backup, onTap: () {  },),
          DrawerItem(icon: Icons.color_lens, text: Strings.chage_color, onTap: () { },),
          DrawerItem(icon: Icons.support, text: Strings.support, onTap: () {  },),
          DrawerItem(icon: Icons.star_rate, text: Strings.rate, onTap: () {  },),
          DrawerItem(icon: Icons.share, text: Strings.share, onTap: () {  },),
          DrawerItem(icon: Icons.privacy_tip, text: Strings.policy, onTap: () {  },),
        ],
      ),
    );
  }
}