import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty/core/router/app_router.dart';
import 'package:rick_morty/core/theme/theme.dart';
import 'package:rick_morty/core/theme/theme_provider.dart';
import 'package:rick_morty/features/favorite/presentation/bloc/favorite_bloc.dart';
import 'package:rick_morty/features/home/presentation/bloc/home_bloc.dart';
import 'core/app/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<HomeBloc>()),
        BlocProvider(create: (context) => di.sl<FavoriteBloc>()),
        // ChangeNotifierProvider(create: (context) => di.sl<ThemeProvider>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: di.sl<AppRouter>().config(),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // theme: di.sl<ThemeProvider>().currentTheme,
      title: "Rick Morthy",
    );
  }
}
