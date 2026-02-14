import 'dart:math';

import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/issues_feature/presentation/pages/issuereturns.dart';
import 'package:librarystore/managebook_feature/presentation/pages/managebook.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/managestudent.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/studentsshows.dart';

class ContiWid extends StatefulWidget {
  const ContiWid({super.key});

  @override
  State<ContiWid> createState() => _ContiWidState();
}

class _ContiWidState extends State<ContiWid> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          children: [
            SizedBox(height: height * 0.03),
            SizedBox(
              width: width * 0.475,
              height: height * 0.13,
              child: Card(
                elevation: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: height * 0.07,
                      width: height * 0.07,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Appcolors.secondary,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.book,
                          size: 35,
                          color: Appcolors.primary,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "120",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Total Books"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(
              width: width * 0.475,
              height: height * 0.13,
              child: Card(
                elevation: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: height * 0.07,
                      width: height * 0.07,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Appcolors.secondary,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.check_box,
                          size: 35,
                          color: Appcolors.primary,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "40",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Issued Books"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: height * 0.03),
        // 2nd row
        Row(
          children: [
            SizedBox(
              width: width * 0.475,
              height: height * 0.13,
              child: Card(
                elevation: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: height * 0.07,
                      width: height * 0.07,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Appcolors.secondary,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.menu_book,
                          size: 35,
                          color: Appcolors.primary,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "120",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Available Books"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(
              width: width * 0.475,
              height: height * 0.13,
              child: Card(
                elevation: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: height * 0.07,
                      width: height * 0.07,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Appcolors.secondary,
                      ),
                      child: Center(
                        child: Icon(
                          Icons.person,
                          size: 35,
                          color: Appcolors.primary,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "40",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Total Student"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // manage books
        SizedBox(height: 10),
        SizedBox(
          width: width,
          height: height * 0.13,
          child: Card(
            elevation: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Icon(Icons.layers, size: 35, color: Appcolors.primary),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Managebook()),
                    );
                  },
                  child: Expanded(
                    flex: 5,
                    child: Text(
                      "Manage Books",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Transform.rotate(
                    angle: pi * -3,
                    child: Icon(Icons.arrow_back_ios),
                  ),
                ),
              ],
            ),
          ),
        ),

        // manage students
        SizedBox(height: 10),
        SizedBox(
          width: width,
          height: height * 0.13,
          child: Card(
            elevation: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Icon(Icons.group, size: 35, color: Appcolors.primary),
                ),

                Expanded(
                  flex: 5,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => Studentsshows(),
                        ),
                      );
                    },
                    child: Text(
                      "Manage Students",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Transform.rotate(
                    angle: pi * -3,
                    child: Icon(Icons.arrow_back_ios),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Issues and returns
        SizedBox(height: 10),
        SizedBox(
          width: width,
          height: height * 0.13,
          child: Card(
            elevation: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 3,
                  child: Icon(
                    Icons.recycling,
                    size: 35,
                    color: Appcolors.primary,
                  ),
                ),

                Expanded(
                  flex: 5,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Issuereturns()),
                      );
                    },
                    child: Text(
                      "Issues & Returns",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Transform.rotate(
                    angle: pi * -3,
                    child: Icon(Icons.arrow_back_ios),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
