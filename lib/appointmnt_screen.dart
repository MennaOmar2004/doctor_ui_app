import 'package:doctor_ui/custom_widgets/button.dart';
import 'package:doctor_ui/custom_widgets/section_name.dart';
import 'package:doctor_ui/custom_widgets/time_container.dart';
import 'package:doctor_ui/model/time_items.dart';
import 'package:flutter/material.dart';

class AppointmntScreen extends StatelessWidget {
  const AppointmntScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back_ios_new_rounded),
                    ),
          
                    Expanded(
                      child: Center(
                        child: Text(
                          "Appointment",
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
          
                SizedBox(height: 37.5),
          
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_fullxfull.5804742914_ap2d.jpg",
                        fit: BoxFit.cover,
                        width: 132,
                        height: 132,
                      ),
                    ),
          
                    SizedBox(width: 21),
          
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Dr.Pankaj",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      
                              SizedBox(width: 15),
                      
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.blue.shade100,
                                ),
                                child: Icon(Icons.messenger_rounded, size: 12),
                              ),
                      
                              SizedBox(width: 15),
                      
                              Container(
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: Colors.blue.shade100,
                                ),
                                child: Icon(Icons.phone, size: 12),
                              ),
                            ],
                          ),
                      
                          SizedBox(height: 14),
                      
                          Text(
                            "denteeth",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff5A88C6)
                            ),
                          ),
                      
                          SizedBox(height: 30),
                      
                          Text(
                            "\$120.00",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Color(0xff5A88C6)
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
          
                SizedBox(height: 40,),
          
                Text("Details",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600
                ),),
          
                SizedBox(height: 17,),
          
                Text("Worem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey
                ),),
          
                SizedBox(height: 29,),
          
                SectionName(title: "Working Hours"),
          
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

                SizedBox(height: 29,),
          
                SectionName(title: "Date"),
          
                SizedBox(height: 25,),
          
                SizedBox(
                  height: 60,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return TimeContainer(timeItems: dayItems[index],);
                    },
                     separatorBuilder: (context, index) => SizedBox(width: 10,),
                      itemCount: dayItems.length),
                ),

                SizedBox(height: 80,),

                ButtonWidget(text: "Book an Appointment"),

                SizedBox(height: 20,),
          
          
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}
