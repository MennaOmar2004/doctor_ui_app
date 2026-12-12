import 'package:doctor_ui/signin_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}



class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    nextPage();
    super.initState();
  }

  void nextPage(){
    Future.delayed(Duration(seconds: 3),
    () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => SignInScreen(),));
    },);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset("assets/images/doctorlogo.png"),
      ),
    );
  }
}