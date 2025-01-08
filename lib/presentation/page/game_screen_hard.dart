import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_kata/application/mix_kata_bloc.dart';
import 'package:mix_kata/presentation/widget/button_text.dart';

class GameScreenHard extends StatelessWidget {
  const GameScreenHard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return BlocConsumer<MixKataBloc, MixKataState>(
      listener: (context, state) {
        if (state is MixKataWinState) {
          Navigator.pushNamed(context, '/end');
        } else if (state is MixKataLoseState) {
          Navigator.pushNamed(context, '/end');
        }
      },
      builder: (context, state) {
        if (state is MixKataLoadedState) {
          return Scaffold(
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              toolbarHeight: screenHeight * 0.126,
              automaticallyImplyLeading: false,
              flexibleSpace: Stack(
                children: [
                  Positioned(
                    top: screenHeight * 0.04730369,
                    left: screenWidth * 0.78125,
                    child: Row(
                      children: [
                        Text(
                          '${state.score}/15',
                          style: TextStyle(
                            fontFamily: 'Baloo',
                            fontSize: screenWidth * 0.02734375,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(
                          width: screenWidth * 0.008203125,
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius.circular(screenWidth * 0.003125),
                            color: Colors.white,
                          ),
                          child: SizedBox(
                            width: screenWidth * 0.0171875,
                            height: screenHeight * 0.04638,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  state.heart,
                  (index) {
                    return Padding(
                      padding: EdgeInsets.only(
                        top: screenHeight * 0.05203407,
                      ),
                      child: Image.asset(
                        'assets/images/icon_heart.png',
                        width: screenWidth * 0.030625,
                        height: screenHeight * 0.04475,
                      ),
                    );
                  },
                ),
              ),
              centerTitle: true,
            ),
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
                Positioned(
                  left: (screenWidth / 2) - (state.answer.length * 36 / 2),
                  top: screenHeight * 0.23653,
                  child: Text(
                    state.answer,
                    style: TextStyle(
                      fontFamily: 'Baloo',
                      fontSize: screenWidth * 0.0375,
                      color: Colors.white,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.331127,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: screenWidth * 0.644270833,
                        child: GridView.builder(
                          itemCount: state.model.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 6,
                            mainAxisSpacing: screenHeight * 0.066225,
                            crossAxisSpacing: screenWidth * 0.0104166,
                          ),
                          itemBuilder: (context, index) {
                            return ButtonText(
                              action: () {
                                context
                                    .read<MixKataBloc>()
                                    .add(SelectTextEvent(state.model[index]));
                              },
                              text: state.model[index],
                            );
                          },
                        ),
                      ),
                      SizedBox(
                        width: screenWidth * 0.021875,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              context
                                  .read<MixKataBloc>()
                                  .add(DeleteTextEvent());
                              print(screenWidth);
                            },
                            style: ElevatedButton.styleFrom(
                              fixedSize: Size(screenWidth * 0.065625,
                                  screenHeight * 0.12772),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    screenWidth * 0.00625),
                              ),
                            ),
                            child: Icon(
                              Icons.clear,
                              color: Color(0xFFD42D2D),
                              size: screenWidth * 0.01640625,
                            ),
                          ),
                          SizedBox(
                            height: screenHeight * 0.0369,
                          ),
                          ElevatedButton(
                            onPressed: () {
                              context
                                  .read<MixKataBloc>()
                                  .add(CheckAnswerEvent(state.answer, 'Hard'));
                            },
                            style: ElevatedButton.styleFrom(
                              fixedSize: Size(
                                  screenWidth * 0.065625, screenHeight * 0.285),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    screenWidth * 0.00625),
                              ),
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              color: Color(0xFFD42D2D),
                              size: screenWidth * 0.0234357,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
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
