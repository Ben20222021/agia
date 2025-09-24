import 'package:abouldcoffre/features/history/domain/entite/etat.dart';

abstract class EtatRepository {
  Future<List<Etat>> getAllEtaat();
  Future<void> deleteEtats();
  Future<void> reinitialisation();
}
