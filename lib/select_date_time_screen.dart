import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/calender.dart';
import 'package:doctor_ui/custom_widgets/section_name.dart';
import 'package:doctor_ui/custom_widgets/time_container.dart';
import 'package:doctor_ui/model/time_items.dart';
import 'package:doctor_ui/payement_screen.dart';
import 'package:flutter/material.dart';

class SelectDateTimeScreen extends StatelessWidget {
  const SelectDateTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          "Select date and time",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff5A88C6),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 50),

                Calender(),

                SizedBox(height: 33),

                SectionName(title: "Available Time Slot"),

                SizedBox(height: 25,),
          
                SizedBox(
                  height: 60,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return TimeContainer(timeItems: timeItems[index],);
                    },
                     separatorBuilder: (context, index) => SizedBox(width: 10,),
                      itemCount: timeItems.length),
                ),

                SizedBox(height: 60,),

                ButtonWidget(text: "Set Appointment",
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => PayementScreen(),));
                },),

                SizedBox(height: 10,),


              ],
            ),
          ),
        ),
      ),
    );
  }
}
