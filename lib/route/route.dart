import 'package:flutter/material.dart';
import 'package:mix_kata/presentation/page/end_screen.dart';
import 'package:mix_kata/presentation/page/game_screen_easy.dart';
import 'package:mix_kata/presentation/page/game_screen_hard.dart';
import 'package:mix_kata/presentation/page/game_screen_normal.dart';
import 'package:mix_kata/presentation/page/home_screen.dart';
import 'package:mix_kata/presentation/page/select_difficulty.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/selectDifficulty':
        return MaterialPageRoute(builder: (_) => SelectDifficulty());
      case '/gameEasy':
        return MaterialPageRoute(builder: (_) => const GameScreenEasy());
      case '/gameNormal':
        return MaterialPageRoute(builder: (_) => const GameScreenNormal());
      case '/gameHard':
        return MaterialPageRoute(builder: (_) => const GameScreenHard());
      case '/end':
        return MaterialPageRoute(builder: (_) => const EndScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text("Error")),
        body: const Center(child: Text("Page not found!")),
      ),
    );
  }
}
