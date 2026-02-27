import 'package:flutter/material.dart';

class Textfieled extends StatelessWidget {
  final String hint;
  final double size;
  final FontWeight? fontWeight;
  final Color color;
  final Widget? icon;
  final InputBorder? focusedBorder;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  const Textfieled({
    super.key,
    required this.color,
    this.validator,
    this.focusedBorder,
    required this.hint,
    required this.size,
    required this.fontWeight,
    this.icon,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,

      decoration: InputDecoration(
        focusedBorder: focusedBorder,
        suffixIcon: icon,
        hint: Text(
          hint,
          style: TextStyle(
            fontSize: size,
            fontFamily: 'inter',
            fontWeight: fontWeight,
            color: color,
          ),
        ),
      ),
    );
  }
}
