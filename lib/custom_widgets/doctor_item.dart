import 'package:doctor_ui/model/doctor_detils.dart';
import 'package:flutter/material.dart';

class DoctorItem extends StatelessWidget {
  final DoctorDetils details;
  final VoidCallback? ontap;
  const DoctorItem({super.key, required this.details, this.ontap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.blue.shade100,
      ),

      child: Row(
        children: [
          Image.asset(details.image, height: 153, width: 138),

          SizedBox(width: 15),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        details.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(
                        details.icon,
                        color: Color(0xff5A88C6),
                      ),
                    ],
                  ),
              
                  SizedBox(height: 18),
              
                  Text(
                    details.detail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400,color: Colors.grey),
                  ),
              
                  SizedBox(height: 20),
              
                  Row(
                    children: [
                      InkWell(
                        onTap:ontap ,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.5,
                            vertical: 6.19,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: Color(0xff5A88C6),
                          ),
                          child: Text(
                            "Book",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Colors.white
                            ),
                          ),
                        ),
                      ),
              
                      Spacer(),
              
                      Icon(Icons.star, color: Colors.amber),
              
                      SizedBox(width: 5),
              
                      Text("${details.rate}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600
                      ),),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
