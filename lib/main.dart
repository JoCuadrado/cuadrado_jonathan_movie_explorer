import 'package:cuadrado_jonathan_movie_explorer/screens/home_screen.dart';
import 'package:flutter/material.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'models/movie.dart';
import 'providers/movie_provider.dart';
import 'screens/movie_detail_screen.dart';
import 'services/api_service.dart';

void main() async {
  await dotenv.load();

  runApp(
    ChangeNotifierProvider(
      create: (_) => MovieProvider(ApiService()),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cuadrado Jonathan Movie explorer',
      home: HomeScreen(),
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final movie = settings.arguments as Movie;

          return PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                MovieDetailScreen(movie: movie),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  // Slide from right to left
                  const begin = Offset(1.0, 0.0);
                  const end = Offset.zero;
                  const curve = Curves.ease;

                  final tween = Tween(
                    begin: begin,
                    end: end,
                  ).chain(CurveTween(curve: curve));

                  return SlideTransition(
                    position: animation.drive(tween),
                    child: child,
                  );
                },
          );
        }
        return null;
      },
    );
  }
}
