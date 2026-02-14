import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/issues_feature/presentation/widget/issuemodel.dart';

class Issuesdesign extends StatelessWidget {
  const Issuesdesign({super.key, required this.issuemodel});
  final Issuemodel issuemodel;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: width,
        height: height * 0.1,
        child: Card(
          elevation: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,

            children: [
              Expanded(
                flex: 3,
                child: Column(children: [Image.network(issuemodel.image)]),
              ),
              Expanded(
                flex: 7,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Column(
                    children: [
                      Row(children: [Text(issuemodel.bookname,style: TextStyle(fontWeight: FontWeight.bold),)]),
                      Row(
                        children: [
                          Text(issuemodel.bookAuthor),
                          Spacer(),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: width*0.15,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: Appcolors.secondary,
                              ),
                              child: Center(
                                child: Text(
                                  issuemodel.issued.toString(),
                                  style: TextStyle(color: Appcolors.background),
                                ),
                              ),
                            ),
                          ),
                        ],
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
