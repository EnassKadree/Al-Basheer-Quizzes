import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Features/home/view/components/background_container.dart';
import 'package:albasheer/Features/home/view/components/custom_home_app_bar.dart';
import 'package:albasheer/Features/profile/view/components/profile_card.dart';
import 'package:flutter/material.dart';

import '../../app/data source/user_data_source.dart';
import '../../app/model/student.dart';
import 'components/profile_image.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
      Student student = UserDataSource().getUser()!.student!;
    return Stack
    (
      children: [
        BackgroundContainer(height: MediaQuery.of(context).size.height/3.5),
        Scaffold
        (
          backgroundColor: Colors.transparent,
          appBar: const CustomHomeAppBar(),
          body: ListView
          (
            children: 
            [
              12.spaceH,
              ProfileImage(student: student).staggerListVertical(0),
              12.spaceH,
              ProfileCard(title: 'اسم المستخدم', subtitle: student.username ?? '').staggerListVertical(1),
              ProfileCard(title: 'الاسم', subtitle: student.name ?? '').staggerListVertical(2),
              ProfileCard(title: 'رقم الهاتف', subtitle: student.phone ?? '').staggerListVertical(3),
              ProfileCard(title: 'الصف', subtitle: student.schoolClass?.name ?? '').staggerListVertical(3),
            ],
          ).mainPadding
        ),
      ],
    );
  }
}
