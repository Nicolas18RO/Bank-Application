import 'package:flutter/material.dart';

class MyButtonHome extends StatelessWidget {
  final Function()? onTap;
  final String text;
  final Color color;

  const MyButtonHome(
      {super.key,
      required this.onTap,
      required this.text,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: 200,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
                color: Color(0xFF002F34),
                fontSize: 13,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
