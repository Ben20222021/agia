import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter/material.dart';

class OperationInfoTilewidget extends StatelessWidget {
  final HomeBloc homeBloc;
  final Operation operation;
  const OperationInfoTilewidget({
    super.key,
    required this.homeBloc,
    required this.operation,
  });

  @override
  Widget build(BuildContext context) {
    final isRecette = operation.type == OperationType.recette;
    final color = isRecette ? Colors.green : Colors.red;

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(
            isRecette ? Icons.arrow_downward : Icons.arrow_upward,
            color: color,
          ),
        ),
        title: Text(
          operation.description,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          'Date: ${operation.date.toLocal().toString().split(' ')[0]} | Mode: ${operation.mode}',
          style: const TextStyle(fontSize: 13, color: Colors.black54),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'FG ${operation.montant.toStringAsFixed(2)}',
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
