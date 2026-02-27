import 'package:appstore/core/utile/textStyle.dart';
import 'package:flutter/material.dart';

class CostumerButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CostumerButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: ElevatedButton(
          onPressed: onPressed,
          child: Text(text, style: Textstylee.buttontext),
          style: TextButton.styleFrom(backgroundColor: Colors.black),
        ),
      ),
    );
  }
}
