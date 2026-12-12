import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  List<String> images = [
      "https://media.slidesgo.com/storage/50116073/medical-collaboration-research1709894481.jpg",
      "https://slideuplift.com/wp-content/uploads/2025/05/Thank-You-Slide-for-Medical-Presentations-0944.jpg",
      "https://media.slidesgo.com/storage/34818116/patients-and-nurses-medical-theme1683011663.jpg",
      "https://media.slidesgo.com/storage/40626487/cream-pastel-palette-healthcare-center-characters1694615855.jpg",
    ];
    int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            height: 150.0,
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                 currentIndex = index;
              });
            },
            ),
          items:
              images.map((i) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: NetworkImage(i),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }).toList(),
        ),
        
        SizedBox(height: 20.5,),

        AnimatedSmoothIndicator(
          activeIndex: currentIndex,
          count: images.length,
          effect: SlideEffect(
            dotHeight: 12,
            dotWidth: 12,
            activeDotColor: Color(0xff5A88C6),
            
          ),
        ),
      ],
    );
  }
}
