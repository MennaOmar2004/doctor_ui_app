import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/text_form_field.dart';
import 'package:flutter/material.dart';

class NewAcountScreen extends StatelessWidget {
  const NewAcountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(

            padding: const EdgeInsets.symmetric(horizontal: 25),
            
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text('Create New Account',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700 ,color: Color(0xFF5A88C6))),
                ),
          
                SizedBox(height: 30),
          
          
                Text("Full Name",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
          
                TextFormFieldWidget(hintText: "Enter your full name"),
          
                SizedBox(height: 26),
          
                Text("Password",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
                TextFormFieldWidget(hintText: "Enter your password", icon: Icons.visibility_off),
          
                SizedBox(height: 16),

                Text("Email",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
                TextFormFieldWidget(hintText: "Enter your email"),
          
                SizedBox(height: 16),

                Text("Mobile Number",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
                TextFormFieldWidget(hintText: "Enter your mobile number"),
          
                SizedBox(height: 50),
          
                ButtonWidget(text: "Sign Up"),
          
                SizedBox(height: 20),
          
                Center(
                  child: Text("Or",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700,color: Color(0xFF858585))),
                ),
          
                SizedBox(height: 10),
          
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(Icons.facebook),
                    ),

                    SizedBox(width: 10),

                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Icon(Icons.g_mobiledata),
                    ),
                  ],
                ),
          
                SizedBox(height: 30),
          
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account? ",
                    style: TextStyle(color: Color(0xFF858585),fontSize: 16, fontWeight: FontWeight.w600)),
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Text("Sign In", style: TextStyle(color: Color(0xFF5A88C6), fontSize: 16, fontWeight: FontWeight.w700))),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}