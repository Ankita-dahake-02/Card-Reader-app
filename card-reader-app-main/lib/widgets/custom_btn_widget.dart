
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomButtonWidget extends StatelessWidget {
  Color btn_color;
  String text;
  GestureLongPressCallback onPressed;

  CustomButtonWidget({required this.text,required this.btn_color,required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
        backgroundColor: btn_color,
        // elevation: 10,
        // shadowColor: const Color.fromARGB(255, 88, 88, 88),
      ),
    );
  }
}
