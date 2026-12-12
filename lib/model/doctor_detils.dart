import 'package:flutter/material.dart';

class DoctorDetils {
  String image ;
  String name ;
  String detail ;
  double rate;
  IconData icon;

  DoctorDetils({
    required this.detail, required this.image,
    required this.name , required this.rate ,
    required this.icon});
}

List <DoctorDetils> doctors = [
  DoctorDetils(detail: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et", image: "assets/images/doctor_1.png", name: "Dr.Pankaj", rate: 5.0 , icon: Icons.favorite_border_outlined),
  DoctorDetils(detail: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et", image: "assets/images/doctor_2.png", name: "Dr.Pankaj", rate: 5.0 ,icon: Icons.favorite),
  DoctorDetils(detail: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et", image: "assets/images/doctor_3.png", name: "Dr.Pankaj", rate: 5.0 ,icon: Icons.favorite),
  DoctorDetils(detail: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et" , image: "assets/images/doctor_1.png", name: "Dr.Pankaj", rate: 5.0 ,icon: Icons.favorite_border_outlined),

];