import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';

abstract class UserRepository {
  Future<User> fetchUser(String password);
  Future<void> saveUser(User user);
}
