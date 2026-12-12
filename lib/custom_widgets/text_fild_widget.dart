import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  final IconData? icon;
  final String text;
  const TextFieldWidget({super.key,  this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return TextField(
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: text,
                helperStyle: TextStyle(
                  fontSize: 14,
                  color: Color(0xff7C7C7C),
                  fontWeight: FontWeight.w600,
                ),
                prefixIcon: Icon(Icons.search, color: Color(0xffC5C5C5)),
                suffixIcon: Icon(icon ,color: Color(0xffC5C5C5),),
                filled: true,
                fillColor: Color(0xffF2F3F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            );
  }
}