class Etatcaisse {
  int? id;
  final DateTime date;
  double montantTotal;
  double montantCash;
  Etatcaisse({
    required this.date,
    required this.montantTotal,
    required this.montantCash,
  });
  void updateMontantTotal(double montant) {
    montantTotal += montant;
  }

  void updateMontantCash(double montant) {
    montantCash += montant;
  }
}
