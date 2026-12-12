import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatelessWidget {
  final String hintText;
  final IconData? icon;
  final TextInputType? textInputType;
  const TextFormFieldWidget({super.key, required this.hintText, this.icon, this.textInputType});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType ,
      cursorColor: Color(0xFF5A88C6),
      decoration: InputDecoration(
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey.shade100,
        hintStyle: TextStyle(color: Color(0xFF858585), fontSize: 18, fontWeight: FontWeight.w400),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade100,),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue),
        ),
        suffixIcon: Icon(icon ,color: Color(0xFF5A88C6)),


      ),
    );
  }
}