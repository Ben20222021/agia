import 'package:abouldcoffre/features/authentification/data/model/user_model.dart';
import 'package:abouldcoffre/features/authentification/data/source/user_data_service.dart';
import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';
import 'package:abouldcoffre/features/authentification/domain/repository/user_repository.dart';

class UserRepositoryImpl extends UserRepository {
  UserDataService? service;
  UserRepositoryImpl() {
    service = UserDataService();
  }
  @override
  Future<User> fetchUser(String password) {
    return service!.fetchUser();
  }

  @override
  Future<void> saveUser(User user) {
    return service!.saveUser(
      UserModel(name: user.name, password: user.password),
    );
  }
}
