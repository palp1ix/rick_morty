import 'package:auto_route/auto_route.dart';
import 'package:rick_morty/core/router/router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: MainLayout.page,
      initial: true,
      children: [
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: FavoritesRoute.page),
      ],
    ),
    AutoRoute(page: CharacterDetailRoute.page),
  ];
}
