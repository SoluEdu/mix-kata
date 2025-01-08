import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_kata/application/mix_kata_bloc.dart';

class CardDialog extends StatelessWidget {
  const CardDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return BlocBuilder<MixKataBloc, MixKataState>(
      builder: (context, state) {
        if (state is MixKataWinState) {
          String difficulty() {
            if (state.difficulty == 'Easy') {
              return '5';
            } else if (state.difficulty == 'Normal') {
              return '10';
            } else if (state.difficulty == 'Hard') {
              return '15';
            } else {
              return 'no difficulty';
            }
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'menang!',
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: screenWidth * 0.05,
                  color: Color(0xFFE14343),
                  decoration: TextDecoration.none,
                  shadows: [
                    Shadow(
                      offset: Offset(
                          -screenWidth * 0.00208333, -screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          screenWidth * 0.00208333, -screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          screenWidth * 0.00208333, screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          -screenWidth * 0.00208333, screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: screenWidth * 0.0015625,
                  ),
                  borderRadius: BorderRadius.circular(screenWidth * 0.0078125),
                  color: Color(0xFFD42D2D),
                ),
                child: SizedBox(
                  width: screenWidth * 0.3453125,
                  height: screenHeight * 0.62251655,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${state.score}/${difficulty()}',
                            style: TextStyle(
                              fontFamily: 'Baloo',
                              color: Colors.white,
                              fontSize: screenWidth * 0.05,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          SizedBox(
                            width: screenWidth * 0.01015625,
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(screenWidth * 0.003125),
                              color: Colors.white,
                            ),
                            child: SizedBox(
                              width: screenWidth * 0.0325,
                              height: screenHeight * 0.088,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: screenHeight * 0.02176,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Nyawa:',
                            style: TextStyle(
                              fontSize: screenWidth * 0.02734375,
                              color: Colors.white,
                              fontFamily: 'Baloo',
                              decoration: TextDecoration.none,
                            ),
                          ),
                          SizedBox(
                            width: screenWidth * 0.00859375,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              state.heart,
                              (index) {
                                return Image.asset(
                                  'assets/images/icon_heart.png',
                                  width: screenWidth * 0.030208333,
                                  height: screenHeight * 0.051088,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: screenHeight * 0.007054357,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<MixKataBloc>().add(ResetEvent());
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(
                              screenWidth * 0.23125, screenHeight * 0.102176),
                          backgroundColor: Color(0xFFEA6060),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(screenWidth * 0.0078125),
                          ),
                          side: BorderSide(
                            color: Colors.white,
                            width: screenWidth * 0.002875,
                          ),
                        ),
                        child: Text(
                          'Main Lagi',
                          style: TextStyle(
                            fontSize: screenWidth * 0.02734375,
                            color: Colors.white,
                            fontFamily: 'Baloo',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: screenHeight * 0.03,
                      ),
                      TextButton(
                          onPressed: () {
                            context.read<MixKataBloc>().add(ResetEvent());
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'Keluar',
                            style: TextStyle(
                              fontSize: screenWidth * 0.02734375,
                              color: Colors.white,
                              fontFamily: 'Baloo',
                            ),
                          ))
                    ],
                  ),
                ),
              ),
            ],
          );
        } else if (state is MixKataLoseState) {
          String difficulty() {
            if (state.difficulty == 'Easy') {
              return '5';
            } else if (state.difficulty == 'Normal') {
              return '10';
            } else if (state.difficulty == 'Hard') {
              return '15';
            } else {
              return 'no difficulty';
            }
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Kalah',
                style: TextStyle(
                  fontFamily: 'Baloo',
                  fontSize: screenWidth * 0.05,
                  color: Color(0xFFE14343),
                  decoration: TextDecoration.none,
                  shadows: [
                    Shadow(
                      offset: Offset(
                          -screenWidth * 0.00208333, -screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          screenWidth * 0.00208333, -screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          screenWidth * 0.00208333, screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                    Shadow(
                      offset: Offset(
                          -screenWidth * 0.00208333, screenHeight * 0.0037843),
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white,
                    width: screenWidth * 0.0015625,
                  ),
                  borderRadius: BorderRadius.circular(screenWidth * 0.0078125),
                  color: Color(0xFFD42D2D),
                ),
                child: SizedBox(
                  width: screenWidth * 0.3453125,
                  height: screenHeight * 0.62251655,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${state.score}/${difficulty()}',
                            style: TextStyle(
                              fontFamily: 'Baloo',
                              color: Colors.white,
                              fontSize: screenWidth * 0.05,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          SizedBox(
                            width: screenWidth * 0.01015625,
                          ),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(screenWidth * 0.003125),
                              color: Colors.white,
                            ),
                            child: SizedBox(
                              width: screenWidth * 0.0325,
                              height: screenHeight * 0.088,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: screenHeight * 0.16176,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          context.read<MixKataBloc>().add(ResetEvent());
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(
                              screenWidth * 0.23125, screenHeight * 0.102176),
                          backgroundColor: Color(0xFFEA6060),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(screenWidth * 0.0078125),
                          ),
                          side: BorderSide(
                            color: Colors.white,
                            width: screenWidth * 0.002875,
                          ),
                        ),
                        child: Text(
                          'Main Lagi',
                          style: TextStyle(
                            fontSize: screenWidth * 0.02734375,
                            color: Colors.white,
                            fontFamily: 'Baloo',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: screenHeight * 0.03,
                      ),
                      TextButton(
                          onPressed: () {
                            context.read<MixKataBloc>().add(ResetEvent());
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'Keluar',
                            style: TextStyle(
                              fontSize: screenWidth * 0.02734375,
                              color: Colors.white,
                              fontFamily: 'Baloo',
                            ),
                          ))
                    ],
                  ),
                ),
              ),
            ],
          );
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
