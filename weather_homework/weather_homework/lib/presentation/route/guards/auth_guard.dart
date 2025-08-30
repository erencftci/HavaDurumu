import 'package:auto_route/auto_route.dart';
import '/presentation/route/app_router.gr.dart';

import 'package:shared_preferences/shared_preferences.dart';

class AuthGuard extends AutoRouteGuard {
  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final pref = await SharedPreferences.getInstance();
    final userID = pref.getString('userID');

    if (userID == null) {
      resolver.next();
      return;
    }
    resolver.redirect(const WeatherRoute());
  }
}
