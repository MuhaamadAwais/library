import 'package:flutter/material.dart';

class Additionmanagestd extends StatelessWidget {
  const Additionmanagestd({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroller = TextEditingController();
    TextEditingController semestercontroller = TextEditingController();
    TextEditingController sessioncontroller = TextEditingController();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    Future<void> addBookSave() async {}
    return Positioned(
      top: 100,
      left: 20,
      right: 20,
      child: Center(
        child: SizedBox(
          width: width * 0.7,
          height: height * 0.7,
          child: Container(
            width: width * 0.7,
            height: height * 0.7,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "ADD New Student",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                SizedBox(
                  width: width * 0.6,
                  height: height * 0.07,
                  child: Container(
                    width: width * 0.6,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: TextFormField(
                      controller: namecontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Student Name"),
                        prefixIcon: Icon(Icons.book, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  width: width * 0.6,
                  height: height * 0.07,
                  child: Container(
                    width: width * 0.6,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: TextFormField(
                      controller: sessioncontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Semester"),
                        prefixIcon: Icon(Icons.book, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                // 2
                SizedBox(
                  width: width * 0.6,
                  height: height * 0.07,
                  child: Container(
                    width: width * 0.6,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    child: TextFormField(
                      controller: sessioncontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Session"),
                        prefixIcon: Icon(Icons.person, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                // 5
                SizedBox(
                  width: width * 0.6,
                  height: height * 0.07,
                  child: Container(
                    width: width * 0.6,
                    height: height * 0.07,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.blue,
                    ),
                    child: Center(
                      child: Text(
                        "ADD Student",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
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
