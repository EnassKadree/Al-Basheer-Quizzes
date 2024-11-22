
import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:flutter/material.dart';

import '../../../../Core/constants/app_colors.dart';
import '../../../../Core/lists/lists.dart';



class ImportantSubjects extends StatelessWidget {
  const ImportantSubjects({
    super.key, 
  });

  @override
  Widget build(BuildContext context) 
  {
    final subjects = Lists().dummySubjects();
    return SizedBox
    (
      height: 110,
      width: 200,
      child: Row(
        children: [
          6.spaceW,
          Expanded(
            child: ListView.builder
            (
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index)
              {
                return Padding(
                  padding: const EdgeInsets.all(4),
                  child: InkWell
                  (
                    onTap: ()
                    {
                      
                    },
                    child: Column
                    (
                      children: 
                      [
                        Container
                        (
                          decoration: BoxDecoration
                          (
                            shape: BoxShape.circle,
                            border: Border.all(width: 1.5, color: AppColors.midNavyColor)
                          ),
                          child: CircleAvatar
                          (
                            radius: 32, 
                            backgroundImage: AssetImage(subjects[index].image!),
                          ),
                        ), 2.spaceH,
                        Text(subjects[index].name!, style: StylesConsts.dialogContent,)
                      ],
                    ),
                  ),
                ).staggerListVertical(index);
              }
            ),
          ),
        ],
      ),
    );
  }
}
