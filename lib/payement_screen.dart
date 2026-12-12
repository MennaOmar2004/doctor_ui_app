import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/text_form_field.dart';
import 'package:doctor_ui/payment_succesfully_screen.dart';
import 'package:flutter/material.dart';

class PayementScreen extends StatelessWidget {
  const PayementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5A88C6),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            SizedBox(height: 41.5),
        
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back_ios_new_rounded),
                    ),
                  ),
        
                  Expanded(
                    child: Center(
                      child: Text(
                        "Payment",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        
            SizedBox(height: 71),
        
            Text(
              "\$120.00",
              style: TextStyle(
                fontSize: 56,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
        
            SizedBox(height: 57.5,),
        
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 25,
                  horizontal: 25,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text(
                        "Doctor Chanaling Payment Method",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                        
                      SizedBox(height: 29),
                        
                      Row(
                        children: [
                          Expanded(
                            child: PayMethodContainer(
                              containerColor: Color(0xff5A88C6),
                              data: "Card Payment",
                              textColor: Colors.white,
                            ),
                          ),
                        
                          SizedBox(width: 15),
                        
                          Expanded(
                            child: PayMethodContainer(
                              containerColor: Colors.grey.shade100,
                              data: "Cash Payment",
                              textColor: Colors.black,
                            ),
                          ),
                        ],
                      ),
                        
                      SizedBox(height: 27),
                        
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Card Number",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                        
                      SizedBox(height: 15),
                        
                      TextFormFieldWidget(
                        hintText: "",
                        textInputType: TextInputType.number,
                      ),
                        
                      SizedBox(height: 25.72),
                        
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    "Expiry Date",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                            
                                SizedBox(height: 15),
                            
                                TextFormFieldWidget(
                                  hintText: "",
                                  textInputType: TextInputType.datetime,
                                ),
                              ],
                            ),
                          ),
                        
                          SizedBox(width: 14),
                        
                          Expanded(
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text(
                                    "CVV",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                            
                                SizedBox(height: 15),
                            
                                TextFormFieldWidget(
                                  hintText: "",
                                  textInputType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                        
                      SizedBox(height: 25.72),
                        
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          "Name",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                        
                      SizedBox(height: 15),
                        
                      TextFormFieldWidget(
                        hintText: "",
                        textInputType: TextInputType.name,
                      ),
                        
                      SizedBox(height: 40),
                        
                      ButtonWidget(text: "Pay Now",
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => PaymentSuccesfullyScreen(),));
                      },)
                        
                        
                        
                        
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PayMethodContainer extends StatelessWidget {
  final String data;
  final Color textColor;
  final Color containerColor;
  const PayMethodContainer({
    super.key,
    required this.data,
    required this.textColor,
    required this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          data,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
