import 'package:abouldcoffre/dependencyinjection.dart';
import 'package:abouldcoffre/features/home/data/repositories/etatcaisserepositoryimpl.dart';
import 'package:abouldcoffre/features/home/data/repositories/operationreposityimpl.dart';
import 'package:abouldcoffre/features/home/data/sources/etatcaissesource.dart';
import 'package:abouldcoffre/features/home/data/sources/operationsource.dart';
import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/domain/usecases/getetats.dart';
import 'package:abouldcoffre/features/home/domain/usecases/operationusecases.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sqflite/sqflite.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeEvent>((event, emit) {
      // TODO: implement event handler
    });
    on<HomeLoadingEvent>((event, emit) async {
      emit(HomeLoading());
      try {
        final Database db = await DatabaseProvider.instance.database;
        final etatCaisseSource = EtatCaisseSource(db: db);
        final repository = Etatcaisserepositoryimpl(source: etatCaisseSource);
        Future getEtatsUseCase =
            Getetats(repository: repository).getLastEtatCaisse();
        //
        final Etatcaisse etatCaisse =
            await getEtatsUseCase ??
            Etatcaisse(
              date: DateTime.now(),
              montantTotal: 0.0,
              montantCash: 0.0,
            );
        // ignore: non_constant_identifier_names
        final operationsource = Operationsource(db: db);
        final operationRepo = Operationreposityimpl(source: operationsource);
        Future getLastFiveOperationsUseCase =
            Operationusecases(
              repository: operationRepo,
            ).getLastFiveOperations();
        final lastFiveOperations =
            await getLastFiveOperationsUseCase ??
            [
              Operation(
                type: "",
                montant: 0,
                date: DateTime.now(),
                mode: "",
                description: "",
              ),
            ];
        emit(HomeLoaded(lastFiveOperations, etatCaisse: etatCaisse));
      } catch (e) {
        emit(HomeError());
      }
    });

    on<NewOperationEvent>((event, emit) async {
      try {
        final Database db = await DatabaseProvider.instance.database;
        final operationsource = Operationsource(db: db);
        final operationRepo = Operationreposityimpl(source: operationsource);
        await Operationusecases(
          repository: operationRepo,
        ).addOperation(event.operation);
        final Operation operation = event.operation;
        final etatCaisseSource = EtatCaisseSource(db: db);
        final etatCaisseRepo = Etatcaisserepositoryimpl(
          source: etatCaisseSource,
        );
        final getLastEtatCaisseUseCase =
            Getetats(repository: etatCaisseRepo).getLastEtatCaisse();
        Etatcaisse etatCaisse =
            await getLastEtatCaisseUseCase ??
            Etatcaisse(
              date: DateTime.now(),
              montantTotal: 0.0,
              montantCash: 0.0,
            );
        switch (operation.mode) {
          case OperationMode.definitif:
            print("definitif");
            switch (operation.type) {
              case OperationType.recette:
                etatCaisse.updateMontantCash(operation.montant);
                etatCaisse.updateMontantTotal(operation.montant);
                break;
              case OperationType.depense:
                etatCaisse.updateMontantCash(-operation.montant);
                etatCaisse.updateMontantTotal(-operation.montant);
                break;
              default:
            }
            break;
          case OperationMode.provisoire:
            switch (operation.type) {
              case OperationType.recette:
                etatCaisse.updateMontantTotal(operation.montant);
                etatCaisse.updateMontantCash(operation.montant);
                break;
              case OperationType.depense:
                etatCaisse.updateMontantCash(-operation.montant);
                break;
              default:
            }
          default:
        }
        await Getetats(repository: etatCaisseRepo).addEtatCaisse({
          'date': DateTime.now().toIso8601String(),
          'montantTotal': etatCaisse.montantTotal,
          'montantCash': etatCaisse.montantCash,
        });
        // Refresh the state with updated data
        emit(OperationSuccess(operation: operation));
      } catch (e) {
        emit(HomeError());
      }
    });

    on<HomeClickedHistory>((event, emit) {
      emit(HomeNavigateToHistory());
    });
  }
}
