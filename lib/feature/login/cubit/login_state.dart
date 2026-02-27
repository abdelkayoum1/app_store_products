abstract class LoginState {}

class Loginstateinitial extends LoginState {}

class Loginstateloading extends LoginState {}

class Loginstatesucces extends LoginState {}

class Loginstatefailure extends LoginState {
  final String error;

  Loginstatefailure({required this.error});
}
