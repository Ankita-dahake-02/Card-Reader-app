// custom_borders.dart
import 'package:card_application/resources/colors.dart';
import 'package:flutter/material.dart';

class CustomBorders {
  static const OutlineInputBorder customOutlineInputBorder1 =
      OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(12),
    ),
  );

  static const OutlineInputBorder customOutlineInputBorder2 =
      OutlineInputBorder(
    borderRadius: BorderRadius.all(
      Radius.circular(30),
    ),
  );

  static final BorderRadius circularBorderRadius1 = BorderRadius.circular(10);
  static final BorderRadius circularBorderRadius2 = BorderRadius.circular(12);
  static final BorderRadius bottomCircularBorderRadius1 = BorderRadius.only(
    bottomLeft: Radius.circular(30.0),
    bottomRight: Radius.circular(30.0),
  );

  static final OutlineInputBorder focusedborder=OutlineInputBorder(
    borderSide: BorderSide(color: CustomColors.primaryColor,width: 2,),
    borderRadius: BorderRadius.circular(15));
}
