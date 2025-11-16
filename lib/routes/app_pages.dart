import 'package:flutter/material.dart';
import '../views/home_view.dart';
import '../views/detail_view.dart';
import 'app_routes.dart';

class AppPages {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case AppRoutes.detail:
        final args = settings.arguments as Map<String, dynamic>?;
        if (args != null && args.containsKey('article')) {
          return MaterialPageRoute(
            builder: (_) => DetailView(article: args['article']),
          );
        }
        return null;
      default:
        return null;
    }
  }
}
