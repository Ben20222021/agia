import 'package:abouldcoffre/features/authentification/presentation/bloc/authentification_bloc.dart';
import 'package:abouldcoffre/features/authentification/presentation/ui/login_form.dart';
import 'package:abouldcoffre/features/authentification/presentation/ui/registration_form.dart';
import 'package:abouldcoffre/features/home/presentation/ui/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authentification extends StatefulWidget {
  const Authentification({super.key});

  @override
  State<Authentification> createState() => _AuthentificationState();
}

class _AuthentificationState extends State<Authentification> {
  final AuthentificationBloc authentificationBloc = AuthentificationBloc();
  @override
  void initState() {
    SharedPreferences.getInstance().then((prefs) {
      switch (prefs.getString("key") == "value") {
        case true:
          authentificationBloc.add(LoginEvent());
          break;
        default:
          authentificationBloc.add(RegistrationEvent());
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthentificationBloc, AuthentificationState>(
        bloc: authentificationBloc,
        listenWhen:
            (previous, current) => current is AuthentificationActionState,
        buildWhen:
            (previous, current) => current is! AuthentificationActionState,
        listener: (context, state) {
          if (state is NavigationToHomeState) {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => Home()));
          } else if (state is ErrorState) {
            ScaffoldMessenger.of(context).showMaterialBanner(
              MaterialBanner(
                content: Text("Mot de passe incorrect"),
                actions: [
                  IconButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
                    },
                    icon: Icon(Icons.close, color: Colors.red),
                  ),
                ],
              ),
            );
          }
        },
        builder: (context, state) {
          switch (state.runtimeType) {
            case LoginState:
              return LoginForm(authentificationBloc: authentificationBloc);
            case RegistrationState:
              return RegistrationForm(
                authentificationBloc: authentificationBloc,
              );
            default:
              return Center(child: Text("Error rendring"));
          }
        },
      ),
    );
  }
}
