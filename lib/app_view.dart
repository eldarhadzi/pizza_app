import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pizza_app/blocs/authentication_bloc/authentication_bloc.dart';
import 'package:pizza_app/screens/auth/blocks/sign_in_bloc/sign_in_bloc.dart';
import 'package:pizza_app/screens/home/blocks/get_pizza_bloc/bloc/get_pizza_bloc.dart';
import 'package:pizza_app/screens/home/views/home_screen.dart';
import 'package:pizza_app/screens/auth/views/welcome_screen.dart';
import 'package:public_repository/pizza_repository.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Pizza Delivery",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          background: Colors.orange.shade50, // main background
          onBackground: Colors.black,

          primary: Colors.orange.shade600, // buttons, highlights
          onPrimary: Colors.white,

          secondary: Colors.deepOrange.shade400, // accents
          tertiary: Colors.orange.shade200, // blurred circle background
        ),
      ),

      home: BlocBuilder<AuthenticationBloc, AuthenticationState>(
        builder: ((context, state) {
          if (state.status == AuthenticationStatus.authenticated) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => SignInBloc(
                    context.read<AuthenticationBloc>().userRepository,
                  ),
                ),
                BlocProvider(create: (context) => GetPizzaBloc(
                  FirebasePizzaRepository(),
                )..add( GetPizza() )
                ),
              ],
              child: HomeScreen(),
            );
          } else {
            return WelcomeScreen();
          }
        }),
      ),
    );
  }
}
