import 'package:abouldcoffre/features/home/domain/entite/operation.dart';

class Operationmodel extends Operation {
  Operationmodel({
    required super.date,
    required super.montant,
    required super.type,
    required super.description,
    required super.mode,
  });

  factory Operationmodel.fromMap(Map<String, dynamic> map) {
    return Operationmodel(
      date: DateTime.parse(map['date']),
      montant: map['montant']?.toDouble() ?? 0.0,
      type: map['type'] ?? '',
      description: map['description'] ?? '',
      mode: map['mode'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'montant': montant,
      'type': type,
      'description': description,
      'mode': mode,
    };
  }
}
