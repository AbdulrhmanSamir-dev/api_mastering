import 'package:api_mastering/cubit/user_cubit.dart';
import 'package:api_mastering/screens/sign_in_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(BlocProvider(
    create: (context) => UserCubit(),
    child: const ApiMaster(),
  ));
}

class ApiMaster extends StatelessWidget {
  const ApiMaster({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignInScreen(),
    );
  }
}
