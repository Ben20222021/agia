import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/home/data/models/etatcaissemodel.dart';
import 'package:abouldcoffre/features/home/data/models/operationmodel.dart';
import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';

class Etatmodel extends Etat {
  Etatmodel({required super.etatcaisse, required super.operation});

  factory Etatmodel.fromMap(Map<String, dynamic> map) {
    Etatcaissemodel model = Etatcaissemodel.fromMap(map);
    Operationmodel modelOp = Operationmodel.fromMap(map);
    return Etatmodel(
      etatcaisse: Etatcaisse(
        date: model.date,
        montantTotal: model.montantTotal,
        montantCash: model.montantCash,
      ),
      operation: Operation(
        type: modelOp.type,
        montant: modelOp.montant,
        date: modelOp.date,
        mode: modelOp.mode,
        description: modelOp.description,
      ),
    );
  }
  Map<String, dynamic> toMap() {
    return {
      "etatcaisse":
          Etatcaissemodel(
            date: etatcaisse.date,
            montantTotal: etatcaisse.montantTotal,
            montantCash: etatcaisse.montantCash,
          ).toMap(),
      "operation":
          Operationmodel(
            date: operation.date,
            montant: operation.montant,
            type: operation.type,
            description: operation.description,
            mode: operation.mode,
          ).toMap(),
    };
  }
}
