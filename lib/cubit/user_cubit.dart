import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  // Sign In Form Key
  GlobalKey<FormState> signInFormKey = GlobalKey();

  // Sign In Email
  TextEditingController signInEmail = TextEditingController();

  // Sign In Password
  TextEditingController signInPassword = TextEditingController();

  // Sign Up Form Key
  GlobalKey<FormState> signUpFormKey = GlobalKey();

  // Profile Pic
  XFile? profilePic;

  // Sign Up Name
  TextEditingController signUpName = TextEditingController();

  // Sign Up Phone Number
  TextEditingController SignUpPhoneNumber = TextEditingController();

  // Sign Up Email
  TextEditingController signUpEmail = TextEditingController();

  // Sign Up Password
  TextEditingController signUpPassword = TextEditingController();

  // Sign Up Confirm Password
  TextEditingController confirmPassword = TextEditingController();
}
