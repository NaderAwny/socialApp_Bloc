import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholar_chat/AuthBloc/AuthBloc.dart';
import 'package:scholar_chat/AuthBloc/AuyhEvent.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/cubitAuth/AuthStates.dart';
import 'package:scholar_chat/helper/show_snack_bar.dart';
import 'package:scholar_chat/pages/resgister_page.dart';
import 'package:scholar_chat/widgets/custom_button.dart';
import 'package:scholar_chat/widgets/custom_text_field.dart';

import 'chat_page.dart';

// ignore: must_be_immutable
class LoginPage extends StatelessWidget {
  static String id = 'login page';

  GlobalKey<FormState> formKey = GlobalKey();

  late String email, password;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: BlocConsumer<AuthBloc, Authstates>(
        listener: (context, state) {
          if (state is AuthSuccessState) {
            showSnackBar(context, 'login successfully', Colors.green);

            Navigator.pushNamed(context, ChatPage.id, arguments: email);
          }
          if (state is AuthErrorState) {
            showSnackBar(context, state.message, Colors.red);
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: kPrimaryColor,
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Form(
                key: formKey,
                child: ListView(
                  children: [
                    SizedBox(
                      height: 75,
                    ),
                    Image.asset(
                      'assets/images/scholar.png',
                      height: 100,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Scholar Chat',
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontFamily: 'pacifico',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 75,
                    ),
                    Row(
                      children: [
                        Text(
                          'LOGIN',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    CustomFormTextField(
                      onChanged: (data) {
                        email = data;
                      },
                      hintText: 'Email',
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    CustomFormTextField(
                      obscureText: true,
                      onChanged: (data) {
                        password = data;
                      },
                      hintText: 'Password',
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    state is AuthLoadingState
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.amber,
                            ),
                          )
                        : CustomButon(
                            onTap: () async {
                              if (formKey.currentState!.validate()) {
                                context
                                    .read<AuthBloc>()
                                    .add(AuthLoginEvent(email, password));

                                // AuthCubit.get(context).loginUser(
                                //     email: email, password: password);
                              }
                            },
                            text: 'LOGIN',
                          ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'dont\'t have an account?',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, RegisterPage.id);
                          },
                          child: Text(
                            '  Register',
                            style: TextStyle(
                              color: Color(0xffC7EDE6),
                            ),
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
    );
  }
}
