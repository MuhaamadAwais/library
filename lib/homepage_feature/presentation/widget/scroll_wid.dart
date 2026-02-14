import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class ScrollWid extends StatefulWidget {
  const ScrollWid({super.key});

  @override
  State<ScrollWid> createState() => _ScrollWidState();
}

class _ScrollWidState extends State<ScrollWid> {
  final List<String> listimage = [
    'assets/images/newdraw.jpg',
    'assets/images/newdraww.jpg',
    'assets/images/newdrawww.jpg',
    // 'assets/images/third.jpg',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 🔥 Preload images (late show issue fix)
    for (var img in listimage) {
      precacheImage(AssetImage(img), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return SizedBox(
      height: height * 0.23,
      width: width,
      child: CarouselSlider(
        items: listimage.map((img) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              img,
              width: width,
              fit: BoxFit.cover, // ❗ fill ki jagah cover
              gaplessPlayback: true, // ❗ blink fix
              filterQuality: FilterQuality.high,
            ),
          );
        }).toList(),
        options: CarouselOptions(
          height: height * 0.23,
          autoPlay: true,
          autoPlayInterval: const Duration(seconds: 3),
          enlargeCenterPage: true,
          viewportFraction: 0.9,
          enableInfiniteScroll: true,
        ),
      ),
    );
  }
}
