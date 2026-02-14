import 'package:flutter/material.dart';
import 'package:librarystore/issues_feature/presentation/widget/issuemodel.dart';
import 'package:librarystore/issues_feature/presentation/widget/listforbooks.dart';
import 'package:librarystore/issues_feature/presentation/widget/searchissue.dart';
import 'package:librarystore/issues_feature/presentation/widget/topissue.dart';

List<Issuemodel> issuemodel = [
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
  Issuemodel(
    image: "",
    bookname: "Atomic habit",
    bookAuthor: "BY james clear",
    issued: true,
  ),
];

class Issuereturns extends StatefulWidget {
  const Issuereturns({super.key});

  @override
  State<Issuereturns> createState() => _IssuereturnsState();
}

class _IssuereturnsState extends State<Issuereturns>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    animation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(_animationController);
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Topissue(),
              Searchissue(),
              Listforbooks(issuemodel: issuemodel),
            ],
          ),
        ),
      ),
    );
  }
}
