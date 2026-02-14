import 'package:flutter/material.dart';
import 'package:librarystore/addbook_feature/presentation/widget/addition_wid.dart';
import 'package:librarystore/addbook_feature/presentation/widget/back_wid.dart';
import 'package:librarystore/addbook_feature/presentation/widget/topconti_wid.dart';

class Addbook extends StatefulWidget {
  const Addbook({super.key});

  @override
  State<Addbook> createState() => _AddbookState();
}

class _AddbookState extends State<Addbook> with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> _animation;
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _animation = Tween<Offset>(begin: Offset(-1, 0), end: Offset.zero).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInCubic),
    );

    animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              BackWid(),
              TopcontiWid(),
              SlideTransition(position: _animation, child: AdditionWid()),
            ],
          ),
        ),
      ),
    );
  }
}
