import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/domain/repositories/operationrepository.dart';

class Operationusecases {
  final Operationrepository repository;
  Operationusecases({required this.repository});

  Future<void> addOperation(Operation operation) async {
    return await repository.addOperation(operation);
  }

  Future<List<Operation>> getAllOperations() async {
    return await repository.getAllOperations();
  }

  Future<Operation?> getOperationById(int id) async {
    return await repository.getOperationById(id);
  }

  Future<List<Operation>> getOperationsByDate(DateTime date) async {
    return await repository.getOperationsByDate(date);
  }

  Future<List<Operation>> getOperationsByMonth(int month) async {
    return await repository.getOperationsByMonth(month);
  }

  Future<void> updateOperation(int id, Operation operation) async {
    return await repository.updateOperation(id, operation);
  }

  Future<void> deleteOperation(int id) async {
    return await repository.deleteOperation(id);
  }

  Future<List<Operation>> getLastFiveOperations() async {
    return await repository.getLastFiveOperations();
  }
}
