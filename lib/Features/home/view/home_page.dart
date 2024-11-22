import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:flutter/material.dart';

import 'components/start_exam_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView
    (
      padding: EdgeInsets.zero,
      children: 
      [
        12.spaceH,
        const StartExamContainer()
      ],
    );
  }
}