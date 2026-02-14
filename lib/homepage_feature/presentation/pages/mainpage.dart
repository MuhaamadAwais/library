import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/addbook_feature/presentation/pages/addbook.dart';
import 'package:librarystore/homepage_feature/presentation/widget/alert_wid.dart';
import 'package:librarystore/homepage_feature/presentation/widget/conti_wid.dart';
import 'package:librarystore/homepage_feature/presentation/widget/intro_wid.dart';
import 'package:librarystore/homepage_feature/presentation/widget/scroll_wid.dart';
import 'package:librarystore/profilepage_feature/presentation/pages/profilepage.dart';

void main() {
  runApp(MaterialApp(home: Mainpage()));
}

class Mainpage extends StatefulWidget {
  const Mainpage({super.key});

  @override
  State<Mainpage> createState() => _MainpageState();
}

class _MainpageState extends State<Mainpage> {
  final List<String> listimage = [
    'assets/images/newdraw.jpg',
    'assets/images/newdraww.jpg',
    // 'assets/images/newdrawww.jpg',
    // 'assets/images/third.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(height: height * 0.02),
                IntroWid(),
                SizedBox(height: height * 0.02),
                // ScrollWid(),
                SizedBox(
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
                ),
                SizedBox(height: height * 0.02),
                AlertWid(),
                SizedBox(height: height * 0.025),
                ContiWid(),
                SizedBox(height: height * 0.05),

                // bottomnavigation
                SizedBox(
                  width: width,
                  height: height * 0.085,
                  child: Card(
                    elevation: 10,
                    color: Colors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.home, color: Appcolors.secondary),
                            Text(
                              "Home",
                              style: TextStyle(
                                color: Appcolors.secondary,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => Addbook(),
                              ),
                            );
                          },
                          child: Chip(
                            label: Text(
                              "ADD Book",
                              style: TextStyle(color: Appcolors.background),
                            ),
                            avatar: Icon(Icons.add, color: Colors.white),
                            backgroundColor: Appcolors.secondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => Profilepage(),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.account_box,
                                color: Appcolors.secondary,
                              ),
                              Text(
                                "account",
                                style: TextStyle(
                                  color: Appcolors.secondary,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
