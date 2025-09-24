import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';
import 'package:abouldcoffre/features/authentification/domain/repository/user_repository.dart';

class UserService {
  final UserRepository repository;
  UserService({required this.repository});
  Future<User> getUser(String password) {
    return repository.fetchUser(password);
  }

  Future<void> saveUser(User user) {
    return repository.saveUser(user);
  }

  Future<bool> authenticate(String password) async {
    User user = await getUser(password);
    return user.password == password;
  }
}
