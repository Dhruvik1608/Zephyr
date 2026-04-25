import 'package:flutter/material.dart';

class CustomField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool? isObsecureText;
  const CustomField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isObsecureText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isObsecureText ?? false,
      decoration: InputDecoration(hintText: hintText),
      validator: (val) {
        if (val!.trim().isEmpty) {
          return "$hintText is Missing";
        }
        return null;
      },
    );
  }
}
