import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';

class Etat {
  Etatcaisse etatcaisse;
  Operation operation;
  Etat({required this.etatcaisse, required this.operation});
}
