import 'package:flutter/material.dart';
import 'package:librarystore/addbook_feature/presentation/widget/addbookmodel.dart';
import 'package:librarystore/managestudent_feature/presentation/pages/addmodelstd.dart';
import 'package:librarystore/managestudent_feature/presentation/widgets/listdesign.dart';

class Liststd extends StatelessWidget {
  const Liststd({super.key, required this.addmodelstd});
  final List<Addmodelstd> addmodelstd;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) =>
          Listdesign(addmodelstd: addmodelstd[index]),
      separatorBuilder: (context, index) => SizedBox(height: 10),
      itemCount: addmodelstd.length,
    );
  }
}
