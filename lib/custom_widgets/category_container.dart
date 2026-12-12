import 'package:flutter/material.dart';

class CategoryContainer extends StatelessWidget {
  final String text;
  const CategoryContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 29,vertical: 25),
      decoration: BoxDecoration(
        color: Color(0xff5A88C6),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600
        ),
      ),
    );
  }
}