import 'package:flutter/material.dart';
import 'package:mix_kata/presentation/widget/card_dialog.dart';

class EndScreen extends StatelessWidget {
  const EndScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/background.png',
            colorBlendMode: BlendMode.screen,
            color: Color(0xffEA6060),
            fit: BoxFit.cover,
          ),
        ),
        Center(
          child: CardDialog(),
        ),
      ],
    );
  }
}
