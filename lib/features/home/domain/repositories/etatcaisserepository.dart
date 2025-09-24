import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';

abstract class EtatCaisseRepository {
  Future<void> addEtatCaisse(Map<String, dynamic> etatCaisse);
  Future<List<Etatcaisse>> getAllEtatCaisses();
  Future<Etatcaisse?> getEtatCaisseById(int id);
  Future<List<Etatcaisse>> getEtatCaissesByDate(DateTime date);
  Future<List<Etatcaisse>> getEtatCaissesByMonth(int month);
  Future<void> updateEtatCaisse(int id, Map<String, dynamic> etatCaisse);
  Future<void> deleteEtatCaisse(int id);
  Future<Etatcaisse?> getLastEtatCaisse();
  Future<void> deleteAll();
}
