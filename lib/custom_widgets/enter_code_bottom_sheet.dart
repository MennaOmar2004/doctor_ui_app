import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/reset_pass_bottom_sheet.dart';
import 'package:flutter/material.dart';

class EnterCodeBottomSheet extends StatelessWidget {
  const EnterCodeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),

          Text(
            "Enter 4 Digits Code",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),

          SizedBox(height: 12),

          Text(
            "Enter the 4 digits code that you received on your email.",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(0xFF5A88C6),
            ),
          ),

          SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CodeContainer(),
              CodeContainer(),
              CodeContainer(),
              CodeContainer(),
            ],
          ),

          SizedBox(height: 35),

          ButtonWidget(text: "Continue",
          onPressed: () {
            showModalBottomSheet(
              context: context,
               builder: (context) => ResetPassBottomSheet(),);
          },),
        ],
      ),
    );
  }
}

class CodeContainer extends StatelessWidget {
  const CodeContainer({super.key});

  @override
  Widget build(BuildContext context) {
  return Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 23 ),
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF677294),
        ),
      ),
      child: TextField(
        cursorColor: Color(0xFF5A88C6),
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        color: Color(0xFF5A88C6),
      ),
      
        decoration: const InputDecoration(
          border: InputBorder.none,
          counterText: ""
        ),
       
      ),
    ),
  );
}
}

