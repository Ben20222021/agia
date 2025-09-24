import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';

class UserModel extends User {
  UserModel({required super.name, required super.password});
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(name: map["name"], password: map["password"]);
  }
  Map<String, dynamic> toMap() {
    return {"name": name, "password": password};
  }
}
