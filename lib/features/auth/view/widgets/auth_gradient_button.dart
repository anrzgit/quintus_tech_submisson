import 'package:flutter/material.dart';

class AuthGradientButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  const AuthGradientButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width,
      height: 60.0,
      child: ElevatedButton(
        onPressed: onPressed,

        child: Text(
          text ?? 'Button',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
