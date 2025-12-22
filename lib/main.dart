import 'package:cancionero/config/base/enviroment.dart';
import 'package:cancionero/data/local/app_database.dart';
import 'package:cancionero/data/repositories/song_repository.dart';
import 'package:cancionero/shared/colors/colors_scheme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'ui/home/view/home_view.dart';
import 'ui/home/view_model/home_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: Environment().getEnvFilePath);
  await Firebase.initializeApp(options: Environment().config.firebaseOptions);

  final db = AppDatabase();
  final repo = SongRepository(db);

  runApp(
    ChangeNotifierProvider(
      create: (_) => HomeViewModel(repo)..loadSongs(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cancionero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: lightColorScheme),
      home: const HomeView(),
    );
  }
}
