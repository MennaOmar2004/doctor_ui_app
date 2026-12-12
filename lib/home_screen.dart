import 'package:doctor_ui/custom_widgets/category_container.dart';
import 'package:doctor_ui/custom_widgets/doctor_item.dart';
import 'package:doctor_ui/custom_widgets/home_slider.dart';
import 'package:doctor_ui/custom_widgets/section_name.dart';
import 'package:doctor_ui/custom_widgets/text_fild_widget.dart';
import 'package:doctor_ui/doctors_screen.dart';
import 'package:doctor_ui/model/doctor_detils.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.network(
                        "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_fullxfull.5804742914_ap2d.jpg",
                        fit: BoxFit.cover,
                        height: 70,
                        width: 70,
                      )
                    ),
            
                    SizedBox(width: 11,),
            
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Hi,Welcome Back,",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey
                          ),),
                          SizedBox(height: 5,),
                          Text("Pankaj Sharma" ,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600
                          ),)
                        ],
                      ),
                    ),
            
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                       Icon(Icons.notifications_outlined),
                        Container(
                        
                          height: 8,
                          width: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.red,
                          ),
                        )
                      ],
                    )
            
                  ],
                ),
          
                SizedBox(height: 40,),
          
                TextFieldWidget(icon: Icons.mic,text: "Search a Doctor",),
          
                SizedBox(height: 31,),
          
                HomeSlider(),
          
                SizedBox(height: 31,),
          
                SectionName(title: "Categories"),

                SizedBox(height: 31,),

                SizedBox(
                  height: 80,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => CategoryContainer(text: "denteeth"),
                     separatorBuilder: (context, index) => SizedBox(width: 15,),
                      itemCount: 5
                  ),
                ),

                SizedBox(height: 31,),

                SectionName(title: "All Doctors" ,ontap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>DoctorsScreen(),));
                },),

                SizedBox(height: 31,),

                DoctorItem(details: DoctorDetils(detail: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et", image: "assets/images/doctor_1.png", name: "Dr.Pankaj", rate: 5.0 , icon: Icons.favorite_border_outlined),)
          
                
          
              ],
            ),
          ),
        )
      );
  }
}