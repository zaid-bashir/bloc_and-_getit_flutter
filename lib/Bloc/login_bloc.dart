import 'package:bloc_getit_demo/Bloc/login_event.dart';
import 'package:bloc_getit_demo/Bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(InitialLogin()) {
    on<ButtonPressed>((buttonPressEvent, emitLoginState) {
      return _onButtonPressed(buttonPressEvent, emitLoginState);
    });
  }
  Future<void> _onButtonPressed(
    ButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    emit(Loading());
    await Future.delayed(Duration(seconds: 4));
    if (event.userName == 'zaid' && event.password == '1234') {
      emit(LoginSuccess());
    } else {
      emit(LoginFailure());
    }
  }
}
