import 'package:abouldcoffre/features/home/data/sources/etatcaissesource.dart';
import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/repositories/etatcaisserepository.dart';

class Etatcaisserepositoryimpl extends EtatCaisseRepository {
  final EtatCaisseSource source;
  Etatcaisserepositoryimpl({required this.source});
  @override
  Future<void> addEtatCaisse(Map<String, dynamic> etatCaisse) async {
    return await source.addEtatCaisse(etatCaisse);
  }

  @override
  Future<void> deleteEtatCaisse(int id) async {
    return await source.deleteEtatCaisse(id);
  }

  @override
  Future<List<Etatcaisse>> getAllEtatCaisses() async {
    return await source.getAllEtatCaisses();
  }

  @override
  Future<Etatcaisse?> getEtatCaisseById(int id) async {
    return await source.getEtatCaisseById(id);
  }

  @override
  Future<List<Etatcaisse>> getEtatCaissesByDate(DateTime date) async {
    return await source.getEtatCaissesByDate(date);
  }

  @override
  Future<List<Etatcaisse>> getEtatCaissesByMonth(int month) async {
    return await source.getEtatCaissesByMonth(month);
  }

  @override
  Future<void> updateEtatCaisse(int id, Map<String, dynamic> etatCaisse) async {
    return await source.updateEtatCaisse(id, etatCaisse);
  }

  @override
  Future<Etatcaisse?> getLastEtatCaisse() async {
    return await source.getLastEtatCaisse();
  }

  @override
  Future<void> deleteAll() {
    return source.resetTable();
  }
}
