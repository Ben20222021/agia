import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/repositories/etatcaisserepository.dart';

class Getetats {
  final EtatCaisseRepository repository;
  Getetats({required this.repository});
  Future<List<Etatcaisse>> call() async {
    return await repository.getAllEtatCaisses();
  }

  Future<Etatcaisse?> getById(int id) async {
    return await repository.getEtatCaisseById(id);
  }

  Future<List<Etatcaisse>> getByDate(DateTime date) async {
    return await repository.getEtatCaissesByDate(date);
  }

  Future<List<Etatcaisse>> getByMonth(int month) async {
    return await repository.getEtatCaissesByMonth(month);
  }

  Future<void> addEtatCaisse(Map<String, dynamic> etatCaisse) async {
    return await repository.addEtatCaisse(etatCaisse);
  }

  Future<void> updateEtatCaisse(int id, Map<String, dynamic> etatCaisse) async {
    return await repository.updateEtatCaisse(id, etatCaisse);
  }

  Future<void> deleteEtatCaisse(int id) async {
    return await repository.deleteEtatCaisse(id);
  }

  Future<Etatcaisse?> getLastEtatCaisse() async {
    return await repository.getLastEtatCaisse();
  }
}
