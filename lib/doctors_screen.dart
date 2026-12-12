import 'package:doctor_ui/appointmnt_screen.dart';
import 'package:doctor_ui/custom_widgets/doctor_item.dart';
import 'package:doctor_ui/custom_widgets/text_fild_widget.dart';
import 'package:doctor_ui/model/doctor_detils.dart';
import 'package:flutter/material.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 27),
          child: Column(
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back_ios_new_rounded)),
                  
                  Expanded(
                    child: Center(
                      child: Text("All Doctors",
                      style: TextStyle(
                        fontSize:26 ,
                        fontWeight:FontWeight.bold ,
                        color: Color(0xff5A88C6) 
                      ),),
                    ),
                  )
                ],
              ),
              
              SizedBox(height: 30,),

              TextFieldWidget(text: "Search a Doctor"),

              SizedBox(height: 30,),

              Expanded(
                child: ListView.separated(
                  itemBuilder:(context, index) {
                    return  DoctorItem(details: doctors[index],ontap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AppointmntScreen(),));
                    },);
                  },
                  separatorBuilder: (context, index) => SizedBox(height:15 ,), 
                  itemCount: doctors.length
                )
              )
            ],
          ),
        )
      ),
    );
  }
}