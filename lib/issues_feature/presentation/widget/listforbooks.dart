import 'package:flutter/material.dart';
import 'package:librarystore/issues_feature/presentation/widget/issuemodel.dart';
import 'package:librarystore/issues_feature/presentation/widget/issuesdesign.dart';

class Listforbooks extends StatelessWidget {
  const Listforbooks({super.key, required this.issuemodel});
  final List<Issuemodel> issuemodel;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) =>
          Issuesdesign(issuemodel: issuemodel[index]),
      separatorBuilder: (context, index) => SizedBox(height: 10),
      itemCount: issuemodel.length,
    );
  }
}
