import 'package:flutter/material.dart';
import 'package:librarystore/Appcolors.dart';
import 'package:librarystore/addbook_feature/presentation/widget/addbookmodel.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/addmodelstd.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/managestudent.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/liststd.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/searchshowstd.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/studentshowtop.dart';

void main() {
  runApp(MaterialApp(home: Studentsshows()));
}

final List<Addmodelstd> addmodelstd = [
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),

  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),

  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),

  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
  Addmodelstd(
    name: "Awais",
    semester: "3",
    session: "2023-2027",
    issuebooks: 3,
  ),
];

class Studentsshows extends StatefulWidget {
  const Studentsshows({super.key});

  @override
  State<Studentsshows> createState() => _StudentsshowsState();
}

class _StudentsshowsState extends State<Studentsshows>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _animation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(_animationController);
    _animationController.repeat();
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
              Studentshowtop(),
              Searchshowstd(),
              Liststd(addmodelstd: addmodelstd),
            ],
          ),
        ),
        floatingActionButton: ScaleTransition(
          scale: _animation,
          child: FloatingActionButton.extended(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => Managestudent()));
            },
            backgroundColor: Appcolors.secondary,
            label: Icon(Icons.add, color: Colors.black),
          ),
        ),
      ),
    );
  }
}
