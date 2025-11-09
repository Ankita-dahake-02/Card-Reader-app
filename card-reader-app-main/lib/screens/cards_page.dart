import 'package:card_application/navigation_routes.dart';
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/images.dart';
import 'package:card_application/resources/strings.dart';
import 'package:flutter/material.dart';

class CardListPage extends StatefulWidget {
  const CardListPage({super.key});

  @override
  State<CardListPage> createState() => _CardListPageState();
}

class _CardListPageState extends State<CardListPage> {
  List <String> list_of_cards=[
    Images.card_1,
    Images.card_2,
    Images.card_3,
    Images.card_1,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.0),
        child: ClipRRect(
          borderRadius: CustomBorders.bottomCircularBorderRadius1,
          child: AppBar(
            leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
            backgroundColor: CustomColors.primaryColor,
            title: Text(Strings.create,style: TextStyle(color: Colors.white),),
            actions: [
              IconButton(
                icon: Icon(Icons.add,color: Colors.white,),
                onPressed: () {
                  Navigator.pushNamed(context, Routes.create_card);
                },
              ),
            ],
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: list_of_cards.length,
        itemBuilder: (context,index){
        return FittedBox(
          fit: BoxFit.fill,
          child: Image.asset(
            list_of_cards[index],
            ),
        );
      })
    );
  }
}