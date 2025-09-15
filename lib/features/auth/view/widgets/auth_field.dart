import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  final String? hintText;
  final TextEditingController? textController;
  final bool isPassword;
  const AuthField({
    super.key,
    required this.hintText,
    required this.textController,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isPassword,
      controller: textController,
      decoration: InputDecoration(hint: Text(hintText ?? 'Enter text')),
      style: const TextStyle(color: Colors.white),
      cursorColor: Colors.white,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      onFieldSubmitted: (value) {},
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $hintText';
        }
        return null;
      },
    );
  }
}
