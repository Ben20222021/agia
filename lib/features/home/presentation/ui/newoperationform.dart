import 'package:abouldcoffre/features/home/domain/entite/operation.dart';
import 'package:abouldcoffre/features/home/presentation/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewOperationForm extends StatefulWidget {
  final HomeBloc homeBloc;
  const NewOperationForm({super.key, required this.homeBloc});

  @override
  State<NewOperationForm> createState() => _NewOperationFormState();
}

class _NewOperationFormState extends State<NewOperationForm> {
  final TextEditingController montant = TextEditingController();
  final TextEditingController description = TextEditingController();
  String mode = OperationMode.provisoire;
  String type = OperationType.depense;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeBloc, HomeState>(
      bloc: widget.homeBloc,
      listenWhen: (previous, current) => current is HomeActionState,
      buildWhen: (previous, current) => current is! HomeActionState,
      listener: (context, state) {
        if (state is OperationSuccess) {
          widget.homeBloc.add(HomeLoadingEvent());
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "Nouvelle opération",
              style: TextStyle(color: Colors.white),
            ),
            centerTitle: true,
            backgroundColor: Colors.indigo.shade800,
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade900, Colors.indigo.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      _buildTextField(
                        controller: montant,
                        label: "Montant",
                        icon: Icons.attach_money,
                        keyboardType: TextInputType.numberWithOptions(),
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: description,
                        label: "Description",
                        icon: Icons.description_outlined,
                      ),
                      const SizedBox(height: 16),
                      _buildDropdown(
                        label: "Mode",
                        value: mode,
                        items: [
                          OperationMode.definitif,
                          OperationMode.provisoire,
                        ],
                        onChanged: (value) {
                          setState(() {
                            mode = value ?? OperationMode.definitif;
                          });
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildDropdown(
                        label: "Type",
                        value: type,
                        items: [OperationType.depense, OperationType.recette],
                        onChanged: (value) {
                          setState(() {
                            type = value ?? OperationType.depense;
                          });
                        },
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          final operation = Operation(
                            type: type,
                            montant: double.tryParse(montant.text) ?? 0,
                            date: DateTime.now(),
                            mode: mode,
                            description: description.text,
                          );
                          widget.homeBloc.add(
                            NewOperationEvent(operation: operation),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: Colors.indigo.shade700,
                          foregroundColor: Colors.white,
                          elevation: 8,
                          shadowColor: Colors.black45,
                        ),
                        child: const Text(
                          "Finaliser l’opération",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.indigo.shade700),
        labelText: label,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        filled: true,
        fillColor: Colors.grey.shade100,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.indigo.shade700, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        filled: true,
        fillColor: Colors.grey.shade100,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.indigo.shade700, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items:
              items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
