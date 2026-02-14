import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/studentgooglebooks_feature/presentation/pages/studentgooglebook.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/bussinessbooks.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/computerbooks.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/englishbooks.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/islamiyatbook.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/studentprofile.dart';
import 'package:librarystore/studenthome_feature/presentation/widgets/urdubook.dart';

class Studenthome extends StatefulWidget {
  const Studenthome({super.key});

  @override
  State<Studenthome> createState() => _StudenthomeState();
}

class _StudenthomeState extends State<Studenthome> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20),
              Studentprofile(),
              SizedBox(height: 20),
              Bussinessbooks(),
              SizedBox(height: 20),
              Islamiyatbook(),
              SizedBox(height: 20),
              Computerbooks(),
              SizedBox(height: 20),
              Englishbooks(),
              SizedBox(height: 20),
              Urdubook(),
              SizedBox(height: 15),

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
                              builder: (context) => Studentgooglebook(),
                            ),
                          );
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(Icons.book_sharp, color: Appcolors.secondary),
                            Text(
                              "all books",
                              style: TextStyle(
                                color: Appcolors.secondary,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        // onTap: () {
                        //   Navigator.of(context).push(
                        //     MaterialPageRoute(
                        //       builder: (context) => Profilepage(),
                        //     ),
                        //   );
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.account_circle,
                              color: Appcolors.secondary,
                            ),
                            Text(
                              "Profile",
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
    );
  }
}
