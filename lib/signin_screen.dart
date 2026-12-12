import 'package:doctor_ui/bottom_nav_screen.dart';
import 'package:doctor_ui/custom_widgets/forget_pass_bottom_sheet_widget.dart';
import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/text_form_field.dart';
import 'package:doctor_ui/new_acount_screen.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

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
                  child: Text('Welcome',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700 ,color: Color(0xFF5A88C6))),
                ),
          
                SizedBox(height: 30),
          
                Text("Sign Up",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
          
                SizedBox(height: 15),
          
                Text("Korem ipsum dolor sit amet, consectetur adipiscing elit.",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400,color: Color(0xFF858585))),
          
                SizedBox(height: 25),
          
                Text("Email",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
          
                TextFormFieldWidget(hintText: "Enter your email"),
          
                SizedBox(height: 26),
          
                Text("Password",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          
                SizedBox(height: 18),
          
                TextFormFieldWidget(hintText: "Enter your password", icon: Icons.visibility_off),
          
                SizedBox(height: 16),
          
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                         builder: (context) => ForgetPassBottomSheetWidget(),
                        );
                    },
                    child: Text("Forget Password",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.black)),
                  ),
                ),
          
                SizedBox(height: 40),
          
                ButtonWidget(text: "Sign In",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => BottomNavScreen()),
                  );
                },
                ),
          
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
                    Text("Don’t have an account? ",
                    style: TextStyle(color: Color(0xFF858585),fontSize: 16, fontWeight: FontWeight.w600)),
                    InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => NewAcountScreen(),));
                      },
                      child: Text("Sign Up", style: TextStyle(color: Color(0xFF5A88C6), fontSize: 16, fontWeight: FontWeight.w700))),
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