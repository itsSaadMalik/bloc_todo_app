import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_bloc/core/extensions/log_extension.dart';
import 'package:todo_app_bloc/features/auth/presentaion/bloc/auth_bloc.dart';
import 'package:todo_app_bloc/features/auth/presentaion/bloc/auth_event.dart';
import 'package:todo_app_bloc/features/auth/presentaion/bloc/auth_state.dart';
import 'package:todo_app_bloc/features/auth/presentaion/screens/login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text('Home Screen')),
          body: state is AuthStateSuccess
              ? SafeArea(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(state.uid),
                        ElevatedButton(
                          onPressed: () {
                            context.read<AuthBloc>().add(AuthLogoutRequested());
                          },
                          child: Text('logout'),
                        ),
                      ],
                    ),
                  ),
                )
              : Center(),
        );
      },
      listener: (BuildContext context, AuthState state) {
        if (state is AuthStateLoggedOut) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        }
        if (state is AuthStateSuccess) {
          'login success to home screen'.log();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('login Successfull${state.message}')),
          );
        }
      },
    );
  }
}
