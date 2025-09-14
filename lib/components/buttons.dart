import 'package:flutter/material.dart';
import 'package:messaging_app/themes/colors.dart';

class MyButton extends StatelessWidget {
  final String text;

  const MyButton({
  super.key,
  required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: MyColor.darkerYellow,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.all(15),
      margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
      child: Center(
        child: Text(text)
        ,
      ),
    );
  }
}