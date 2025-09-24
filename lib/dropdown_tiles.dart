import 'package:flutter/material.dart';

class CountryCodes extends StatelessWidget {
  final ImageProvider flagImage;
  final String code;

  const CountryCodes({
    super.key,
    required this.flagImage,
    required this.code,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image(
          image: flagImage,
          width: 24,
          height: 16,
          fit: BoxFit.cover,
        ),
        const SizedBox(width: 8), // space between flag and text
        Text(
          code,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white, // matches dropdown theme
          ),
        ),
      ],
    );
  }
}
