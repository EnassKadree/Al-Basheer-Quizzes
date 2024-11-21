import 'package:albasheer/Features/app/data%20source/user_data_source.dart';

import '../../../Core/base/base_cubit.dart';
import '../model/user.dart';

class UserCubit extends BaseCubit<User?> 
{
  UserCubit() : super(null);

  void login(User user) 
  {
    UserDataSource().saveUser(user);
    emit(user);
  }

  void logout() 
  {
    UserDataSource().clearUser();
    emit(null);
  }
}
