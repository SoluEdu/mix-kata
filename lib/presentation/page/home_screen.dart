import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: screenWidth * 0.34765625,
                  height: screenHeight * 0.22708,
                ),
                SizedBox(
                  height: screenHeight * 0.197,
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/selectDifficulty');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFE64A4A),
                    fixedSize:
                        Size(screenWidth * 0.151171875, screenHeight * 0.09428),
                    shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(screenWidth * 0.00625),
                        side: BorderSide(
                          color: Colors.white,
                          width: screenWidth * 0.003125,
                        )),
                  ),
                  child: Text(
                    'Main',
                    style: TextStyle(
                      fontSize: screenWidth * 0.025,
                      fontFamily: 'Baloo',
                      color: Colors.white,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
