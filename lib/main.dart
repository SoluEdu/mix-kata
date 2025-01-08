import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_kata/application/mix_kata_bloc.dart';
import 'package:mix_kata/infrastructure/highscore_database.dart';
import 'package:mix_kata/route/route.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final mixKataHighScoreDatabase = MixKataHighScoreDatabase();
  runApp(App(
    mixKataHighScoreDatabase: mixKataHighScoreDatabase,
  ));
}

class App extends StatelessWidget {
  final MixKataHighScoreDatabase mixKataHighScoreDatabase;

  const App({
    super.key,
    required this.mixKataHighScoreDatabase,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          MixKataBloc(mixKataHighScoreDatabase)..add(StartGameEvent()),
      child: MaterialApp(
        initialRoute: '/',
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );
  }
}
