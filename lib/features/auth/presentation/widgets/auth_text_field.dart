// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  // for the keyboard type
  final TextInputType keyboardType;

  // incase it is a password, we can just pass a bool to this
  final bool isPassword;
  const AuthTextField({
    super.key,
    required this.hintText, 
    required this.controller,
    // this is false by default, so i dont have to always pass it
    this.isPassword = false, 
    // so i don't have to always pass in the type of text
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        // i do not need to do much because i have done bulk of the design in the theme
        hintText: hintText,
      ),
      validator: (value) {
        // this will help us validate the value
        if (value!.isEmpty) {
          return '$hintText cannot be empty';
        } else {
          return null;
        }
      },
      obscureText: isPassword,
      keyboardType: keyboardType,
    );
  }
}
