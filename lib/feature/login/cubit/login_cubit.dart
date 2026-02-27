import 'package:appstore/feature/login/cubit/login_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  final Dio dio;
  LoginCubit(this.dio) : super(Loginstateinitial());

  Future<void> getlogin({
    required String password,
    required String email,
  }) async {
    try {
      emit(Loginstateloading());
      var reponse = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {"username": email, "password": password},
        options: Options(headers: {"Content-Type": "application/json"}),
      );
      if (reponse.statusCode == 200) {
        emit(Loginstatesucces());
      } else {
        emit(Loginstatefailure(error: 'error'));
      }
    } catch (e) {
      emit(Loginstatefailure(error: e.toString()));
    }
  }
}
