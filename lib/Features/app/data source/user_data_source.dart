import 'dart:convert';

import '../../../main.dart';
import '../model/user.dart';

class UserDataSource
{
  static const String _userKey = 'user';
  void saveUser(User user)  
  {
    final userJson = jsonEncode(user.toJson());
    prefs.setString(_userKey, userJson);
  }

  User? getUser()  
  {
    final userJsonString = prefs.getString(_userKey); 

    if (userJsonString != null) 
    {
      final Map<String, dynamic> userMap = jsonDecode(userJsonString); 
      return User.fromJson(userMap); 
    }

    return null;
  }

  void clearUser()  
  {
    prefs.remove(_userKey);
  }
}