class Operation {
  int? id;
  final String type; // depense ou recette
  final double montant;
  final DateTime date;
  final String mode; // definitif ou provisoire
  final String description;

  Operation({
    required this.type,
    required this.montant,
    required this.date,
    required this.mode,
    required this.description,
  });

  String get getType => type;
  double get getMontant => montant;
  DateTime get getDate => date;
  String get getMode => mode;
  String get getDescription => description;
}

class OperationType {
  static const String depense = 'depense';
  static const String recette = 'recette';
}

class OperationMode {
  static const String definitif = 'definitif';
  static const String provisoire = 'provisoire';
}
