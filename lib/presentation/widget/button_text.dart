import 'package:flutter/material.dart';

class ButtonText extends StatelessWidget {
  final String text;
  final VoidCallback action;
  const ButtonText({
    super.key,
    this.text = 'Be',
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return ElevatedButton(
      onPressed: action,
      style: ElevatedButton.styleFrom(
        fixedSize: Size(screenWidth * 0.090625, screenHeight * 0.212),
        backgroundColor: Color(0xFFEA6060),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(screenWidth * 0.00625),
        ),
        side: BorderSide(
          color: Colors.white,
          width: screenWidth * 0.003125,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Baloo',
          fontSize: (screenWidth < 1288)
              ? screenWidth * 0.01325
              : screenWidth * 0.03125,
          color: Colors.white,
        ),
      ),
    );
  }
}
