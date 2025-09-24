import 'package:abouldcoffre/dependencyinjection.dart';
import 'package:abouldcoffre/features/history/data/sources/etatsource.dart';
import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/home/data/repositories/etatcaisserepositoryimpl.dart';
import 'package:abouldcoffre/features/home/data/repositories/operationreposityimpl.dart';
import 'package:abouldcoffre/features/home/data/sources/etatcaissesource.dart';
import 'package:abouldcoffre/features/home/data/sources/operationsource.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sqflite/sqflite.dart';

part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  HistoryBloc() : super(HistoryInitial()) {
    on<HistoryEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<HistoryLoadingEvent>((event, emit) async {
      emit(HistoryLoading());
      final Database db = await DatabaseProvider.instance.database;
      final EtatCaisseSource caisseSource = EtatCaisseSource(db: db);
      final Etatcaisserepositoryimpl caisseRepository =
          Etatcaisserepositoryimpl(source: caisseSource);
      final Operationsource operationSource = Operationsource(db: db);
      final Operationreposityimpl operation = Operationreposityimpl(
        source: operationSource,
      );
      final Etatsource source = Etatsource(
        caisse: caisseRepository,
        operation: operation,
      );
      List<Etat> etas = await source.getAllEtat();
      emit(HistoryLoaded(etats: etas));
    });
  }
}
