import 'package:appstore/core/router/app_router.dart';
import 'package:appstore/core/utile/costumer_button.dart';
import 'package:appstore/core/utile/textStyle.dart';
import 'package:appstore/core/utile/textfieled.dart';
import 'package:appstore/feature/login/cubit/login_cubit.dart';
import 'package:appstore/feature/login/cubit/login_state.dart';
import 'package:appstore/feature/login/widget/divider.dart';
import 'package:appstore/feature/login/widget/login_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    GlobalKey<FormState> key = GlobalKey<FormState>();
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is Loginstatesucces) {
              GoRouter.of(context).push(AppRouter.homescreen);
            } else if (state is Loginstatefailure) {
              Text(state.error);
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Colors.white,

              body: SingleChildScrollView(
                child: Form(
                  key: key,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 30.0),
                        child: Center(
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 20,
                              fontFamily: 'inter',
                              fontWeight: FontWeight.normal,
                              color: Color(0xff14304A),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'Hi! Welcome',
                        style: TextStyle(
                          fontSize: 22,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          color: Color(0xffC4C4C4),
                        ),
                      ),
                      SizedBox(height: 30),
                      Padding(
                        padding: const EdgeInsets.only(right: 200.0),
                        child: Container(
                          // color: Colors.red,
                          width: 100,
                          height: 20,
                          child: Text(
                            textAlign: TextAlign.start,
                            'Email Address',
                            style: Textstylee.textfieled,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0, right: 20),
                        child: Textfieled(
                          controller: email,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'please remplir le champ';
                            } else {
                              return null;
                            }
                          },
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black),
                          ),
                          hint: 'Enter Your Email',
                          size: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffC4C4C4),
                        ),
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(right: 200.0),
                        child: Container(
                          width: 100,
                          height: 20,
                          //  color: Colors.red,
                          child: Text('Password', style: Textstylee.textfieled),
                        ),
                      ),
                      //  SizedBox(height: 2),
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0, right: 20),
                        child: Textfieled(
                          controller: password,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'please remplir le champ';
                            } else {
                              return null;
                            }
                          },
                          icon: Icon(Icons.visibility),
                          hint: 'Enter Your Password',
                          size: 20,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffC4C4C4),
                        ),
                      ),
                      SizedBox(height: 10),

                      state is Loginstateloading
                          ? Center(child: CircularProgressIndicator())
                          : CostumerButton(
                              onPressed: () {
                                print(email.text);
                                if (key.currentState!.validate()) {
                                  context.read<LoginCubit>().getlogin(
                                    password: password.text,
                                    email: email.text,
                                  );
                                }
                              },

                              text: 'Login In',
                            ),
                      SizedBox(height: 20),

                      Text(
                        'Forget your password ?',
                        style: Textstylee.forgetpassword,
                      ),
                      SizedBox(height: 10),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: divider(),
                      ),
                      SizedBox(height: 50),
                      Logicontainer(),
                      SizedBox(height: 20),
                      Text(
                        'Don’t have an account ?',
                        style: Textstylee.accounttext,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Create an Account  ',
                            style: Textstylee.textbody.copyWith(fontSize: 12),
                          ),

                          Text(
                            'Sign In',
                            style: Textstylee.textbody.copyWith(
                              fontSize: 12,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
