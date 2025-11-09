import 'package:card_application/resources/colors.dart';
import 'package:flutter/material.dart';

class ViewCardPageIconContainer extends StatelessWidget {
  final IconData icon;
  final String iconname;
  ViewCardPageIconContainer({required this.icon, required this.iconname});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 13),
        child: Column(
          children: [
            Icon(
              icon,
              color: CustomColors.primaryColor,
              size: 30,
            ),
            Text(
              iconname,
              style: TextStyle(color: CustomColors.primaryColor),
            )
          ],
        ),
      ),
    );
  }
}

class CardWidget extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle1;
  final String subtitle2;

  CardWidget(
      {required this.image,
      required this.title,
      required this.subtitle1,
      required this.subtitle2
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: double.maxFinite,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: 
          NetworkImage(image
              
              ),
          fit: BoxFit.fill,
        ),
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child:  Center(
            child:Text("")
        ),
      ),
    );

  }
}
