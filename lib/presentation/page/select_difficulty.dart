import 'package:flutter/material.dart';
import 'package:mix_kata/infrastructure/highscore_database.dart';

class SelectDifficulty extends StatelessWidget {
  SelectDifficulty({super.key});
  final database = MixKataHighScoreDatabase();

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
              color: const Color(0xffEA6060),
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Pilih Kesulitan',
                  style: TextStyle(
                    fontSize: screenWidth * 0.0375,
                    fontFamily: 'Baloo',
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: screenHeight * 0.08418),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDifficultyCard(
                      context,
                      difficulty: 'Easy',
                      color: const Color(0xB3FF8989),
                      routeName: '/gameEasy',
                    ),
                    SizedBox(width: screenWidth * 0.0375),
                    _buildDifficultyCard(
                      context,
                      difficulty: 'Normal',
                      color: const Color(0xFFD42D2D),
                      routeName: '/gameNormal',
                    ),
                    SizedBox(width: screenWidth * 0.0375),
                    _buildDifficultyCard(
                      context,
                      difficulty: 'Hard',
                      color: const Color(0xB3430303),
                      routeName: '/gameHard',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyCard(BuildContext context,
      {required String difficulty,
      required Color color,
      required String routeName}) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(screenWidth * 0.00625),
          border: Border.all(
            color: Colors.white,
            width: screenWidth * 0.003125,
          ),
        ),
        child: SizedBox(
          width: screenWidth * 0.1703125,
          height: screenHeight * 0.4011354,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                difficulty,
                style: TextStyle(
                  fontSize: screenWidth * 0.0375,
                  fontFamily: 'Baloo',
                  color: Colors.white,
                ),
              ),
              FutureBuilder<List<HighScore>>(
                future: database.getAllScores(difficulty),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    final score = snapshot.data!.first;
                    return Column(
                      children: [
                        Text(
                          '${score.heart} nyawa',
                          style: TextStyle(
                            fontSize: screenWidth * 0.01875,
                            fontFamily: 'Poppins_Light',
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '${score.score} kata',
                          style: TextStyle(
                            fontSize: screenWidth * 0.01875,
                            fontFamily: 'Poppins_Light',
                            color: Colors.white,
                          ),
                        ),
                      ],
                    );
                  } else {
                    return Text(
                      '0 nyawa\n0 kata',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: screenWidth * 0.01875,
                        fontFamily: 'Poppins_Light',
                        color: Colors.white,
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
