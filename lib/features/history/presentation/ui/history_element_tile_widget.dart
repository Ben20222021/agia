import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:flutter/material.dart';

class HistoryElementTileWidget extends StatelessWidget {
  final Etat etat;
  const HistoryElementTileWidget({super.key, required this.etat});

  @override
  Widget build(BuildContext context) {
    final isDepense = etat.operation.type == OperationType.depense;
    final typeColor = isDepense ? Colors.red.shade700 : Colors.green.shade700;

    return GestureDetector(
      onTap: () => _showDetailsDialog(context),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Operation type badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  etat.operation.getType,
                  style: TextStyle(
                    color: typeColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              // Amount & Date
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    etat.operation.getDate.toString().split('.')[0],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Amount badge with subtle color
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: typeColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'FG ${etat.operation.montant.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: typeColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Solde: FG ${etat.etatcaisse.montantTotal.toStringAsFixed(2)}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetailsDialog(BuildContext context) {
    final isDepense = etat.operation.type == OperationType.depense;
    final typeColor = isDepense ? Colors.red.shade700 : Colors.green.shade700;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    "Détails de l'opération",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),
                _buildDetailRow(
                  Icons.date_range,
                  "Date opération",
                  etat.operation.getDate.toString().split('.')[0],
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  Icons.info,
                  "Description",
                  etat.operation.description,
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  Icons.monetization_on,
                  "Montant",
                  'FG ${etat.operation.montant.toStringAsFixed(2)}',
                  badgeColor: typeColor.withOpacity(0.15),
                  textColor: typeColor,
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  Icons.account_balance,
                  "Solde total",
                  'FG ${etat.etatcaisse.montantTotal.toStringAsFixed(2)}',
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  Icons.money,
                  "Liquidité",
                  'FG ${etat.etatcaisse.montantCash.toStringAsFixed(2)}',
                ),
                const SizedBox(height: 20),
                Center(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo.shade600,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      "Fermer",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(
    IconData icon,
    String label,
    String value, {
    Color badgeColor = Colors.transparent,
    Color textColor = Colors.black87,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey.shade700, size: 20),
        const SizedBox(width: 10),
        Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: TextStyle(
                color: textColor,
                fontWeight:
                    badgeColor != Colors.transparent
                        ? FontWeight.bold
                        : FontWeight.normal,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
