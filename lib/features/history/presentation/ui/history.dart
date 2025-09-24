import 'package:abouldcoffre/features/history/domain/entite/etat.dart';
import 'package:abouldcoffre/features/history/presentation/bloc/history_bloc.dart';
import 'package:abouldcoffre/features/history/presentation/ui/history_element_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  final HistoryBloc historyBloc = HistoryBloc();

  @override
  void initState() {
    super.initState();
    historyBloc.add(HistoryLoadingEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Historique", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: BlocConsumer<HistoryBloc, HistoryState>(
        bloc: historyBloc,
        listenWhen: (previous, current) => current is HistoryActionState,
        buildWhen: (previous, current) => current is! HistoryActionState,
        listener: (context, state) {
          // Handle actions if needed
        },
        builder: (context, state) {
          if (state is HistoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HistoryLoaded) {
            final List<Etat> etas = state.etats;
            if (etas.isEmpty) {
              return const Center(
                child: Text(
                  "Aucune opération historique pour le moment",
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: etas.length,
              itemBuilder: (context, index) {
                final Etat etat = etas[index];
                return HistoryElementTileWidget(etat: etat);
              },
            );
          } else {
            return const Center(
              child: Text(
                "Une erreur inattendue est survenue",
                style: TextStyle(fontSize: 16, color: Colors.redAccent),
              ),
            );
          }
        },
      ),
    );
  }
}
