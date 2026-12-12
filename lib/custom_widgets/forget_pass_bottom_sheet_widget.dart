import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/text_form_field.dart';
import 'package:doctor_ui/custom_widgets/enter_code_bottom_sheet.dart';
import 'package:flutter/material.dart';

class ForgetPassBottomSheetWidget extends StatelessWidget {
  const ForgetPassBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),

          Text("Forgot password",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
      
          SizedBox(height: 12),
      
          Text("Enter your email for the verification proccesss,we will send 4 digits code to your email.",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Color(0xFF5A88C6))),
      
          SizedBox(height: 20),
      
          TextFormFieldWidget(hintText: "Email"),
      
          SizedBox(height: 35),
      
          ButtonWidget(text: "Continue",
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (context) => EnterCodeBottomSheet(),
            );
          },
          ),
        ],
      ),
    );
  }
}