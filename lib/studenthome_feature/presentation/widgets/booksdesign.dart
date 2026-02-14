import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/studenthome_feature/presentation/pages/studentbooksmodel.dart';

class Booksdesign extends StatelessWidget {
  const Booksdesign({super.key, required this.studentbooksmodel});
  final Studentbooksmodel studentbooksmodel;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      width: width * 0.4,
      height: height * 0.28,
      decoration: BoxDecoration(
        color: Appcolors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Image Section
            ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              child: Image.network(
                studentbooksmodel.bookimagepath,
                width: width * 0.35,
                height: height * 0.2,
                fit: BoxFit.cover,
              ),
            ),

            /// Text Section
            Text(
              studentbooksmodel.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Appcolors.background,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
