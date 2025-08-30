import 'package:auto_route/auto_route.dart';
import '/presentation/route/app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends $AppRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: WeatherWrapper.page, initial: true, children: [
          AutoRoute(page: WeatherRoute.page, initial: true),
          AutoRoute(page: WeatherOptionsRoute.page),
          AutoRoute(page: WeatherDetailRoute.page),
          AutoRoute(page: SearchWeatherRoute.page)
        ]),
      ];
}
