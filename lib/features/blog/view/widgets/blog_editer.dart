import 'package:flutter/material.dart';

class BlogEditer extends StatelessWidget {
  final TextEditingController textEditingController;
  final int? maxLines;
  final String hintText;
  const BlogEditer({
    super.key,
    required this.hintText,
    required this.textEditingController,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: null,
      controller: textEditingController,
      decoration: InputDecoration(hintText: hintText),
      validator: (value) {
        if (value!.isEmpty) {
          return '$hintText is missing';
        }
        return null;
      },
    );
  }
}
