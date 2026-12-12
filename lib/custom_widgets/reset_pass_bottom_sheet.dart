import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/text_form_field.dart';
import 'package:flutter/material.dart';

class ResetPassBottomSheet extends StatelessWidget {
  const ResetPassBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60),

          Text("Reset password",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
      
          SizedBox(height: 12),
      
          Text("Set the new password for your account so you can login and access all the features.",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Color(0xFF5A88C6))),
      
          SizedBox(height: 20),
      
          TextFormFieldWidget(hintText: "New Password",icon: Icons.visibility_off,),
          
          SizedBox(height: 20),
      
          TextFormFieldWidget(hintText: "Re-enter Password",icon: Icons.visibility_off,),
      
          SizedBox(height: 35),
      
          ButtonWidget(text: "Update Password",
          onPressed: () {
            
          },
          ),
        ],
      ),
    );
  }
}