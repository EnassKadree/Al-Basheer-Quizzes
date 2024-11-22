part of 'functions.dart';


extension ShowChooseQuizDialog on Functions
{
  Future<dynamic> showChooseQuizDialog({required BuildContext context, Subject? subject}) 
  {
    return showDialog
    (
      context: context,
      barrierDismissible: false,
      builder: (context) => Builder(
        builder: (context) 
        {
          return AlertDialog
          (
            insetPadding: EdgeInsets.symmetric(
              horizontal: 20,
              vertical: MediaQuery.of(context).viewInsets.bottom > 0 ? 0 : 100,
            ),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 40).copyWith(top: 0),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(20.0),
              ),
            ),
            content: 
            BlocProvider
            (
              create: (context) => PopUpStepperCubit(),
              child: CustomStepperScreen(
                titles: const [
                  'اختر المادة',
                  'اختر الوحدة',
                  'اختر الاختبار'
                ],
                titlesButtons: const ['', '', '', ''],
                children: [
                  FirstStepPopUp(subject: subject),
                  const SecondStepPopUp(),
                  const ThirdStepPopUp(),
                ],
                onPressed: () {},
              ),
            ),
          );
        }
      ),
    );
  }
}