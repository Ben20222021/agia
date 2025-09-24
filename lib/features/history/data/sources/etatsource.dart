import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/domain/repositories/etatcaisserepository.dart';
import 'package:abouldcoffre/features/home/domain/repositories/operationrepository.dart';

class Etatsource {
  final EtatCaisseRepository caisse;
  final Operationrepository operation;
  Etatsource({required this.caisse, required this.operation});

  Future<List<Etat>> getAllEtat() async {
    // 1️⃣ Fetch all EtatCaisses
    final List<Etatcaisse> listEtatCaisse = await caisse.getAllEtatCaisses();

    // 2️⃣ Fetch all Operations
    final List<Operation> listOperation = await operation.getAllOperations();
    // 3️⃣ Combine both lists
    final List<Etat> combined = [];

    int len = listOperation.length - 1;
    int len2 = listEtatCaisse.length - 1;
    while (len >= 0) {
      combined.add(
        Etat(etatcaisse: listEtatCaisse[len2], operation: listOperation[len]),
      );
      len--;
      len2--;
    }
    return combined;
  }

  Future<void> deleteAllEtat() {
    try {
      caisse.deleteAll();
    } catch (e) {
      print(e.toString());
    }
    return operation.deleteAll();
  }
}
