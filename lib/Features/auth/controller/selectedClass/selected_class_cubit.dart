
import '../../../../Core/base/base_cubit.dart';
import '../../../app/model/class.dart';

class SelectedClassCubit extends BaseCubit<SchoolClass?> {
  SelectedClassCubit() : super(null);

  void selectClass(SchoolClass? selectedClass) {
    emit(selectedClass);
  }
}
