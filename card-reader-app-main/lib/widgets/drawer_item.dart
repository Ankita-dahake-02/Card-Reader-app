import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:flutter/material.dart';

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final GestureTapCallback onTap;

  DrawerItem({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Container(
          height: height*0.05,
          margin: EdgeInsets.only(left: 10,right: 10,top: 10),
          padding: EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: CustomBorders.circularBorderRadius2,
            border: Border.all(color: CustomColors.primaryColor,width: 2)
          ),
          child: InkWell(
            child: Row(
              children: [
                Icon(icon, color: CustomColors.primaryColor),
                SizedBox(width: 10,),
                Text(text,style: TextStyle(color: Colors.grey,fontSize: 20,fontWeight: FontWeight.w700),)
              ],
            ),
            onTap: onTap,
          ),
        );
  }
}