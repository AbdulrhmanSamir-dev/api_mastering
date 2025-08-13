import 'package:api_mastering/cubit/user_cubit.dart';
import 'package:api_mastering/widgets/already_have_an_account_widget.dart';
import 'package:api_mastering/widgets/custom_form_button.dart';
import 'package:api_mastering/widgets/custom_input_field.dart';
import 'package:api_mastering/widgets/page_header.dart';
import 'package:api_mastering/widgets/page_heading.dart';
import 'package:api_mastering/widgets/pick_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit=context.read<UserCubit>();
    return  SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key:cubit.signUpFormKey,
            child:   Column(
              children: [
                const PageHeader(),
                const PageHeading(title: 'Sign-up'),
                //! Image
                const PickImageWidget(),
                const SizedBox(height: 16),
                //! Name
                CustomInputField(
                  labelText: 'Name',
                  hintText: 'Your Name',
                  isDense: true,
                  controller:cubit.signUpName ,
                ),
                const SizedBox(height: 16),
                //!Email
                CustomInputField(
                  labelText: 'Email',
                  hintText: 'Your email',
                  isDense: true,
                  controller: cubit.signUpEmail,
                ),
                const SizedBox(height: 16),
                //! Phone Number
                CustomInputField(
                  labelText: 'Phone number',
                  hintText: 'Your phone number ex:01234567890',
                  isDense: true,
                  controller: cubit.SignUpPhoneNumber,
                ),
                const SizedBox(height: 16),
                //!Password
                CustomInputField(
                  labelText: 'Password',
                  hintText: 'Your password',
                  isDense: true,
                  controller: cubit.signUpPassword,
                ),
                const SizedBox(height: 16),
                //! Confirm Password
                CustomInputField(
                  labelText: 'Confirm Password',
                  hintText: 'Confirm Your password',
                  isDense: true,
                  controller: cubit.confirmPassword,
                ),
                const SizedBox(height: 22),
                //!Sign Up Button
                const CustomFormButton(innerText: 'Sign Up'),
                const SizedBox(height: 18),
                // !Already have an account widget
                const AlreadyHaveAnAccountWidget(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
