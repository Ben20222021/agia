import 'package:abouldcoffre/features/authentification/data/model/user_model.dart';
import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserDataService {
  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("name", user.name);
    prefs.setString("password", user.password);
    prefs.setString("key", "value");
  }

  Future<User> fetchUser() async {
    final prefs = await SharedPreferences.getInstance();
    return User(
      name: prefs.getString("name") ?? "",
      password: prefs.getString("password") ?? "",
    );
  }
}
