import 'package:flutter/material.dart';

class AdditionmanageWid extends StatelessWidget {
  const AdditionmanageWid({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController titlecontroller = TextEditingController();
    TextEditingController authorcontroller = TextEditingController();
    TextEditingController genrecontroller = TextEditingController();
    TextEditingController isbncontroller = TextEditingController();
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    // Future<void> showCamera() async {
    //   ImagePicker imagePicker = ImagePicker();
    //   imagePicker.pickImage(source: ImageSource.camera);
    // }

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
                  "ADD New Book",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                // image select
                // SizedBox(
                //   width: width * 0.22,
                //   height: height * 0.15,
                //   child: GestureDetector(
                //     onTap: () {
                //       showCamera();
                //     },
                //     child: Container(
                //       width: width * 0.22,
                //       height: height * 0.15,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(20),
                //         color: Colors.white,
                //       ),
                //       child: Center(
                //         child: Icon(Icons.add_a_photo, color: Colors.black),
                //       ),
                //     ),
                //   ),
                // ),
                // 1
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
                      controller: titlecontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Book Id"),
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
                      controller: titlecontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Book Title"),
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
                      controller: authorcontroller,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hint: Text("Author"),
                        prefixIcon: Icon(Icons.person, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                // 3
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
                      controller: genrecontroller,
                      decoration: InputDecoration(
                        hint: Text("Categroy"),
                        prefixIcon: Icon(Icons.menu_book, color: Colors.black),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),

                // 4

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
                        "ADD Book",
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
