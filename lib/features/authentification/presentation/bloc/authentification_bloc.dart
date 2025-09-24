import 'package:abouldcoffre/features/authentification/data/repository/user_repository_impl.dart';
import 'package:abouldcoffre/features/authentification/domain/entity/user.dart';
import 'package:abouldcoffre/features/authentification/domain/usecases/user_service.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'authentification_event.dart';
part 'authentification_state.dart';

class AuthentificationBloc
    extends Bloc<AuthentificationEvent, AuthentificationState> {
  AuthentificationBloc() : super(AuthentificationInitial()) {
    final UserRepositoryImpl repository = UserRepositoryImpl();
    final UserService service = UserService(repository: repository);
    on<AuthentificationEvent>((event, emit) {});
    on<RegistrationEvent>((event, emit) {
      emit(RegistrationState());
    });
    on<LoginEvent>((event, emit) {
      emit(LoginState());
    });
    on<ClickLoginUserButtonEvent>((event, emit) {
      add(NavigatingToHomeEvent(password: event.password));
    });
    on<ClickSavingUserButtonEvent>((event, emit) {
      service.saveUser(event.user);
      emit(LoginState());
    });
    on<NavigatingToHomeEvent>((event, emit) async {
      String password = event.password;
      bool authenticationResult = await service.authenticate(password);
      switch (authenticationResult) {
        case true:
          User user = await service.getUser(password);
          emit(NavigationToHomeState(user: user));
          break;
        default:
          emit(ErrorState());
      }
    });
  }
}
