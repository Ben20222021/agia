import 'package:abouldcoffre/features/home/data/models/operationmodel.dart';
import 'package:abouldcoffre/features/home/data/sources/operationsource.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/domain/repositories/operationrepository.dart';

class Operationreposityimpl extends Operationrepository {
  final Operationsource source;
  Operationreposityimpl({required this.source});

  @override
  Future<void> addOperation(Operation operation) {
    Operationmodel op = Operationmodel(
      date: operation.date,
      montant: operation.montant,
      type: operation.type,
      description: operation.description,
      mode: operation.mode,
    );
    Map<String, dynamic> operat = op.toMap();
    return source.addOperation(operat);
  }

  @override
  Future<void> deleteOperation(int id) {
    return source.deleteOperation(id);
  }

  @override
  Future<List<Operation>> getAllOperations() {
    Future<List<Map<String, dynamic>>> list = source.getAllOperations();
    return list.then(
      (maps) => maps.map((map) => Operationmodel.fromMap(map)).toList(),
    );
  }

  @override
  Future<Operation?> getOperationById(int id) {
    return source.getOperationById(id).then((map) {
      if (map != null) {
        return Operationmodel.fromMap(map);
      } else {
        return null;
      }
    });
  }

  @override
  Future<List<Operation>> getOperationsByDate(DateTime date) {
    return source
        .getOperationsByDate(date)
        .then(
          (maps) => maps.map((map) => Operationmodel.fromMap(map)).toList(),
        );
  }

  @override
  Future<List<Operation>> getOperationsByMonth(int month) {
    return source
        .getOperationsByMonth(month)
        .then(
          (maps) => maps.map((map) => Operationmodel.fromMap(map)).toList(),
        );
  }

  @override
  Future<void> updateOperation(int id, Operation operation) {
    Operationmodel op = Operationmodel(
      date: operation.date,
      montant: operation.montant,
      type: operation.type,
      description: operation.description,
      mode: operation.mode,
    );
    Map<String, dynamic> operat = op.toMap();
    return source.updateOperation(id, operat);
  }

  @override
  Future<List<Operation>> getLastFiveOperations() {
    return source.getLastFiveOperations().then(
      (maps) => maps.map((map) => Operationmodel.fromMap(map)).toList(),
    );
  }

  @override
  Future<void> deleteAll() {
    return source.resetTable();
  }
}
