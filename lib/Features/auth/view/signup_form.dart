import 'package:albasheer/Core/Extensions/space_extension.dart';
import 'package:albasheer/Core/Extensions/widget.extenstion.dart';
import 'package:albasheer/Core/components/custom_progress_indicator.dart';
import 'package:albasheer/Core/functions/functions.dart';
import 'package:albasheer/Features/app/model/class.dart';
import 'package:albasheer/Features/auth/controller/selectedClass/selected_class_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Core/components/custom_button.dart';
import '../../../Core/constants/styles_constants.dart';
import '../controller/register/register_cubit.dart';
import 'components/classes_drop_downBuilder.dart';
import 'components/custom_text_form_field.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) 
  {

    final cubit = BlocProvider.of<RegisterCubit>(context);
    return BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) 
        {
          if (state is RegisterSuccess) 
          {
            Functions().showAlertDialog(context, true,
                'تم إنشاء الحساب بنجاح يرجى الاشتراك ودفع الرسوم لدى الإدارة لتفعيل حسابك');
            clearForm(cubit);
          }
          if (state is RegisterFailure) 
          {
            Functions().showAlertDialog(context, false, state.message);
          }
    }, builder: (context, state) {
      return CustomProgressIndicator(
        inAsyncCall: state is RegisterLoading,
        child: BlocBuilder<SelectedClassCubit, SchoolClass?>
        (
          builder: (context, selectedClass) 
          {
            return Scaffold(
            bottomNavigationBar: CustomButton(title: 'إنشاء حساب', onPressed: (){register(selectedClass, cubit);}),
          body: Form
          (
            key: cubit.formKey,
            child: SingleChildScrollView
            (
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('إنشاء حساب', style: StylesConsts.titleText),
                  16.spaceH,
                  CustomTextFromField(
                    label: 'الاسم',
                    controller: cubit.nameCon,
                    type: TextInputType.name,
                  ),
                  12.spaceH,
                  CustomTextFromField(
                    label: 'رقم الهاتف',
                    controller: cubit.phoneCon,
                    type: TextInputType.phone,
                  ),
                  12.spaceH,
                  CustomTextFromField(
                    label: 'اسم المستخدم',
                    controller: cubit.usernameCon,
                    type: TextInputType.text,
                  ),
                  12.spaceH,
                  CustomTextFromField(
                    label: 'كلمة السر',
                    controller: cubit.passwordCon,
                    type: TextInputType.visiblePassword,
                  ),
                  12.spaceH,
                  const ClassesDropDownBuilder(),
                  12.spaceH,
                ],
              ).staggerListVertical(0),
            ),
          ),
        );})
      );
    });
  }

  register(SchoolClass? selectedClass, RegisterCubit cubit) async
  {
    if(cubit.formKey.currentState!.validate() && selectedClass != null)
    {
      await cubit.register
      (
        name: cubit.nameCon.text,
        username: cubit.usernameCon.text,
        password: cubit.passwordCon.text,
        phone: cubit.phoneCon.text,
        classId: selectedClass.id!
      );
    }
  }

  clearForm(RegisterCubit cubit)
  {
    cubit.nameCon.clear();
    cubit.usernameCon.clear();
    cubit.phoneCon.clear();
    cubit.passwordCon.clear();
  }
}

