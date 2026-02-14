import 'package:flutter/material.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/additionmanagestd.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/backmanagestd_wid.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/topcontimanagestd.dart';

class Managestudent extends StatefulWidget {
  const Managestudent({super.key});

  @override
  State<Managestudent> createState() => _ManagestudentState();
}

class _ManagestudentState extends State<Managestudent>
    with SingleTickerProviderStateMixin {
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
              BackmanagestdWid(),
              Topcontimanagestd(),
              SlideTransition(position: _animation, child: Additionmanagestd()),
            ],
          ),
        ),
      ),
    );
  }
}
