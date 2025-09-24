part of 'history_bloc.dart';

@immutable
sealed class HistoryState {}

final class HistoryInitial extends HistoryState {}

abstract class HistoryActionState extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<Etat> etats;
  HistoryLoaded({required this.etats});
}

class HistoryElementOpened extends HistoryActionState {}

class HistoryElementClosed extends HistoryActionState {}

class HistoryNavigatingToHome extends HistoryActionState {}
