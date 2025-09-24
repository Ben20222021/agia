import 'package:abouldcoffre/features/home/domain/entite/operation.dart';

abstract class Operationrepository {
  Future<void> addOperation(Operation operation);
  Future<List<Operation>> getAllOperations();
  Future<Operation?> getOperationById(int id);
  Future<List<Operation>> getOperationsByDate(DateTime date);
  Future<List<Operation>> getOperationsByMonth(int month);
  Future<void> updateOperation(int id, Operation operation);
  Future<void> deleteOperation(int id);
  Future<List<Operation>> getLastFiveOperations();
  Future<void> deleteAll();
}
