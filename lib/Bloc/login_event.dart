abstract class LoginEvent {}

class ButtonPressed extends LoginEvent {
  final String userName;
  final String password;
  ButtonPressed({required this.userName, required this.password});
}
