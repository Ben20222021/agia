import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/history/domain/repository/etatrepository.dart';

class Etatusecases {
  final EtatRepository repository;
  Etatusecases({required this.repository});

  Future<List<Etat>> getAllEtats() {
    return repository.getAllEtaat();
  }

  Future<void> deleteEtatd() {
    return repository.deleteEtats();
  }

  Future<void> reinitialiser() {
    return repository.reinitialisation();
  }
}
