import 'package:auto_route/auto_route.dart';
import 'package:rick_morty/core/app/bottom_nav_bar.dart';
import 'package:rick_morty/features/favorite/presentation/pages/favorite.dart';
import 'package:rick_morty/features/home/presentation/pages/home.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      path: '/',
      page: DashboardRoute.page,
      children: [
        AutoRoute(path: 'home', page: HomeRoute.page),
        AutoRoute(path: 'favorite', page: FavoriteRoute.page),
      ],
    ),
  ];
}