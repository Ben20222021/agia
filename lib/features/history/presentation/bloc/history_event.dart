part of 'history_bloc.dart';

@immutable
sealed class HistoryEvent {}

class HistoryLoadingEvent extends HistoryEvent {}

class HistoryLoadedEvent extends HistoryEvent {}

class HistoryElementClicked extends HistoryEvent {}

class HistoryElementCloseButtonClicked extends HistoryEvent {}
