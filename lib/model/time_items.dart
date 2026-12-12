
import 'package:flutter/material.dart';

class TimeItems {
  final String data;
  final Color textColor;
  final Color containerColor;

  TimeItems({required this.containerColor,required this.data ,required this.textColor});
}

List<TimeItems> timeItems = [
  TimeItems(data: "10.00 AM", containerColor: Colors.grey.shade100, textColor: Colors.black),
  TimeItems(data: "11.00 AM", containerColor: Colors.grey.shade100, textColor: Colors.black),
  TimeItems(data: "12.00 AM", containerColor: Color(0xff5A88C6), textColor: Colors.white),
  TimeItems(data: "1.00 AM", containerColor: Colors.grey.shade100, textColor: Colors.black),
];

List<TimeItems> dayItems = [
  TimeItems(data: "Sun 4", containerColor: Color(0xff5A88C6), textColor: Colors.white),
  TimeItems(data: "Mon 5", containerColor: Colors.grey.shade100, textColor: Colors.black),
  TimeItems(data: "Tue 6", containerColor: Colors.grey.shade100, textColor: Colors.black),
  TimeItems(data: "Wen 7", containerColor: Colors.grey.shade100, textColor: Colors.black),
];