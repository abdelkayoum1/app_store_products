import 'package:flutter/material.dart';

class divider extends StatelessWidget {
  const divider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.black, thickness: 2, height: 4)),
        Padding(
          padding: const EdgeInsets.only(right: 5.0, left: 5),
          child: Text(
            'Or sign in with ',
            style: TextStyle(
              fontSize: 12,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              color: Color(0xffC4C4C4),
            ),
          ),
        ),
        Expanded(child: Divider(color: Colors.black, thickness: 2, height: 4)),
      ],
    );
  }
}
