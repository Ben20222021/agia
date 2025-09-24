part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

abstract class HomeActionState extends HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final Etatcaisse etatCaisse;
  final List<Operation> lastFiveOperations;
  HomeLoaded(this.lastFiveOperations, {required this.etatCaisse});
}

class HomeError extends HomeState {
  final String message;
  HomeError({this.message = "An error occurred"});
}

class OperationSuccess extends HomeActionState {
  final Operation operation;
  OperationSuccess({required this.operation});
}

class HomeNavigateToHistory extends HomeActionState {}
