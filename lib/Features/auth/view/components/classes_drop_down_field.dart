
import 'package:albasheer/Core/constants/styles_constants.dart';
import 'package:albasheer/Features/app/model/class.dart';
import 'package:albasheer/Features/auth/controller/selectedClass/selected_class_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClassesDropDownField extends StatelessWidget {
  const ClassesDropDownField({
    super.key,
    required this.items,
    required this.text, this.selectedClass,
  });

  final String text;
  final List<SchoolClass> items;
  final SchoolClass? selectedClass;

  @override
  Widget build(BuildContext context) 
  {
    return AnimatedContainer
    (
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 250),
      child: DropdownButtonFormField<SchoolClass>
      (
        isExpanded: true,
        hint: Text(text, style: StylesConsts.dropDownText,),
        value: selectedClass,
        style: StylesConsts.dropDownText,
        items: items
        .map((SchoolClass item) => DropdownMenuItem<SchoolClass>(
              value: item,
              child: Row(
                children: [
                  Flexible(
                    child: Text('${item.name}', maxLines: 1,softWrap: true,),
                  ),
                ],
              ),
            ))
        .toList(),
        onChanged: (SchoolClass? newValue) 
        {
          context.read<SelectedClassCubit>().selectClass(newValue);
        },
        validator: (value)
        {
          if(value == null)
          {
            return 'الحقل مطلوب';
          }
          return null;
        },
          ),
    );
  }
}
