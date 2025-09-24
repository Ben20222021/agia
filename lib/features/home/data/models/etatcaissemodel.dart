import 'package:abouldcoffre/features/home/domain/entite/etatcaisse.dart';

class Etatcaissemodel extends Etatcaisse {
  Etatcaissemodel({
    required super.date,
    required super.montantTotal,
    required super.montantCash,
  });

  factory Etatcaissemodel.fromMap(Map<String, dynamic> map) {
    Etatcaissemodel etatcaisse = Etatcaissemodel(
      date: DateTime.parse(map['date']),
      montantTotal: map['montantTotal']?.toDouble() ?? 0.0,
      montantCash: map['montantCash']?.toDouble() ?? 0.0,
    );
    etatcaisse.id = map["id"];
    return etatcaisse;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'montantTotal': montantTotal,
      'montantCash': montantCash,
    };
  }
}
