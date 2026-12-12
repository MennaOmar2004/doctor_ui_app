
import 'package:flutter/material.dart';

class SectionName extends StatelessWidget {
  final String title;
  final VoidCallback? ontap;
  
  const SectionName({
    super.key,
    required this.title, 
     this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        InkWell(
          onTap: ontap,
          child: Text(
            "See all",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}