import 'package:api_mastering/cubit/user_cubit.dart';
import 'package:api_mastering/screens/profile_screen.dart';
import 'package:api_mastering/widgets/custom_form_button.dart';
import 'package:api_mastering/widgets/dont_have_an_account.dart';
import 'package:api_mastering/widgets/forget_password_widget.dart';
import 'package:api_mastering/widgets/page_header.dart';
import 'package:api_mastering/widgets/page_heading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/custom_input_field.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<UserCubit>();
    Size size = MediaQuery.sizeOf(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xffEEF1F3),
        body: Column(
          children: [
            const PageHeader(),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: cubit.signInFormKey,
                    child: Column(
                      children: [
                        const PageHeading(title: 'Sign-In'),
                        //!Email
                         CustomInputField(
                          labelText: 'Email',
                          hintText: 'Your email',
                           controller: cubit.signInEmail,
                        ),
                        const SizedBox(height: 16),
                        //!Password
                         CustomInputField(
                          labelText: 'Password',
                          hintText: 'Your password',
                          obscureText: true,
                          suffixIcon: true,
                           controller: cubit.signInPassword,
                        ),
                        const SizedBox(height: 16),
                        //! Forget Password
                        ForgetPasswordWidget(size: size),
                        const SizedBox(height: 20),
                        // ! Sign In Button
                        CustomFormButton(
                          innerText: 'Sign In',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProfileScreen(),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 18),
                        // ! Don't Have An Account
                        DontHaveAnAccount(size: size),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
