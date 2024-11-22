import 'package:bloc/bloc.dart';

import '../../../app/model/class.dart';

class SelectedClassCubit extends Cubit<SchoolClass?> {
  SelectedClassCubit() : super(null);

  void selectClass(SchoolClass? selectedClass) {
    emit(selectedClass);
  }
}
