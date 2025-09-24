part of 'authentification_bloc.dart';

@immutable
sealed class AuthentificationState {}

final class AuthentificationInitial extends AuthentificationState {}

abstract class AuthentificationActionState extends AuthentificationState {}

class RegistrationState extends AuthentificationState {}

class LoginState extends AuthentificationState {}

class NavigationToHomeState extends AuthentificationActionState {
  final User user;
  NavigationToHomeState({required this.user});
}

class ErrorState extends AuthentificationActionState {}
