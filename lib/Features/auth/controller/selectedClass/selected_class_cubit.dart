import 'package:bloc/bloc.dart';

import '../../../app/model/class.dart';

class SelectedClassCubit extends Cubit<Class?> {
  SelectedClassCubit() : super(null);

  void selectClass(Class? selectedClass) {
    emit(selectedClass);
  }
}
