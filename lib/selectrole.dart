import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/signinpage.dart';
import 'package:librarystore/studenthome_feature/presentation/pages/studenthome.dart';

class Selectrole extends StatefulWidget {
  const Selectrole({super.key});

  @override
  State<Selectrole> createState() => _SelectroleState();
}

class _SelectroleState extends State<Selectrole> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(height: height * 0.1),
                Text(
                  "Select Your Role",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),

                SizedBox(height: height * 0.1),
                SizedBox(
                  width: width * 0.8,
                  height: height * 0.25,
                  child: GestureDetector(
                    onTap: () {
                      context.go('/home');
                    },
                    child: Card(
                      color: Appcolors.accent,
                      elevation: 10,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Image.asset("assets/images/admin.png"),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                "Admin",
                                style: TextStyle(
                                  color: Appcolors.background,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Divider(
                                  thickness: 2,
                                  color: Appcolors.background,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                "Manage the System",
                                style: TextStyle(
                                  color: Appcolors.background,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: height * 0.1),
                SizedBox(
                  width: width * 0.8,
                  height: height * 0.25,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => Studenthome()),
                      );
                    },
                    child: Card(
                      color: Appcolors.secondary,
                      elevation: 10,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Expanded(
                              flex: 3,
                              child: Image.asset("assets/images/students.png"),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                "Student",
                                style: TextStyle(
                                  color: Appcolors.background,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Divider(
                                  thickness: 2,
                                  color: Appcolors.background,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Text(
                                "Access the Resources",
                                style: TextStyle(
                                  color: Appcolors.background,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
