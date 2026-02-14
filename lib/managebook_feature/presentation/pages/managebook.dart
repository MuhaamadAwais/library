import 'package:flutter/material.dart';
import 'package:librarystore/managebook_feature/presentation/widget/additionmanage_wid.dart';
import 'package:librarystore/managebook_feature/presentation/widget/backmanage_wid.dart';
import 'package:librarystore/managebook_feature/presentation/widget/topcontimanage_wid.dart';

class Managebook extends StatefulWidget {
  const Managebook({super.key});

  @override
  State<Managebook> createState() => _ManagebookState();
}

class _ManagebookState extends State<Managebook>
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
              BackmanageWid(),
              TopcontimanageWid(),
              SlideTransition(position: _animation, child: AdditionmanageWid()),
            ],
          ),
        ),
      ),
    );
  }
}
