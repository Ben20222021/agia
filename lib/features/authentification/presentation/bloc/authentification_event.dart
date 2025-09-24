part of 'authentification_bloc.dart';

@immutable
sealed class AuthentificationEvent {}

class RegistrationEvent extends AuthentificationEvent {}

class LoginEvent extends AuthentificationEvent {}

class ClickSavingUserButtonEvent extends AuthentificationEvent {
  final User user;
  ClickSavingUserButtonEvent({required this.user});
}

class ClickLoginUserButtonEvent extends AuthentificationEvent {
  final String password;
  ClickLoginUserButtonEvent({required this.password});
}

class NavigatingToHomeEvent extends AuthentificationEvent {
  final String password;
  NavigatingToHomeEvent({required this.password});
}
