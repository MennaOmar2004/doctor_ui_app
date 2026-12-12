import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:flutter/material.dart';

class PaymentSuccesfullyScreen extends StatelessWidget {
  const PaymentSuccesfullyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset("assets/images/success.png"),
          ),

          SizedBox(height: 30,),

          Text("Congratulations",
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: Color(0xff5A88C6)
          ),),

          SizedBox(height: 18,),

          Text("Your Payment Is Successfully",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),),

          SizedBox(height: 100,),


          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: ButtonWidget(text: "Back",
            onPressed: () {
              Navigator.pop(context);
            },),
          ),

          


        ],
      ),
    );
  }
}