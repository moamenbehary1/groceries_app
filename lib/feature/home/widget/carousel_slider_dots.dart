import 'package:flutter/material.dart';
import 'package:carousel_slider_dots/carousel_slider_dots.dart';

class CarouselSliderDots extends StatelessWidget {
  const CarouselSliderDots({super.key});

  @override
  Widget build(BuildContext context) {
    return SmoothCarousel.builder(
      itemCount: 3,
      itemBuilder: (context, index, realIndex) =>
          customCarouselSliderDots(imageUrl: 'assets/Image/banner.png'),
      options: const CarouselOptions(
        height: 120,
        enableInfiniteScroll: false,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 3),
        viewportFraction: 1.2,
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        scrollDirection: Axis.horizontal,
        aspectRatio: 16 / 9,
      ),
      indicator: const CarouselIndicatorOptions(
        position: IndicatorPosition.onItem,
        alignment: Alignment.bottomCenter,
        style: SmoothDotIndicatorStyle(
          activeColor: Color(0xff53B175),
          inactiveColor: Color(0xffa9a59e),
          spacing: 8,
          dotWidth: 8,
          dotHeight: 8,
        )
      ),
    );
  }
}

Widget customCarouselSliderDots({required String imageUrl}) {
  return Container(
    margin: const EdgeInsets.only(right: 15),
    height: 120,

    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(imageUrl),
        fit: BoxFit.none,
      ),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(width: 1, color: const Color(0xffF2F3F2)),
    ),
  );
}
