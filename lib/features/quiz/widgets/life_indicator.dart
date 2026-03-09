import 'package:flutter/material.dart';

class LifeIndicator extends StatelessWidget {
  final int lives;

  const LifeIndicator({super.key, required this.lives});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Icon(
            index < lives ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
            size: 30,
          ),
        );
      }),
    );
  }
}
