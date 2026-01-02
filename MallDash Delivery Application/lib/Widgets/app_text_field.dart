import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Widget? prefix;
  final TextInputType? keyboardType;
  final TextDirection? textDirection;
  final TextDirection? hintirectrion;
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.prefix,
    this.textDirection,
    this.keyboardType,
    this.hintirectrion,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      textDirection: this.textDirection,
      controller: controller,
      keyboardType: this.keyboardType ?? TextInputType.phone,
      decoration: InputDecoration(
        hintText: hint,
        hintTextDirection: hintirectrion ?? TextDirection.ltr,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        prefixIcon: prefix,
        isDense: true,
      ),
    );
  }
}
