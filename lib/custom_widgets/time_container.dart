import 'package:doctor_ui/model/time_items.dart';
import 'package:flutter/material.dart';

class TimeContainer extends StatelessWidget {
  final TimeItems timeItems ;

  const TimeContainer({super.key, required this.timeItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 22,vertical: 18),
      decoration: BoxDecoration(
        color: timeItems.containerColor,
        borderRadius: BorderRadius.circular(10)
      ),
      child: Text(timeItems.data,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w400,
        color: timeItems.textColor
      ),),
    );
  }
}