import 'package:get/get.dart';
import 'package:next/views/splash.dart';
import 'views/home_view.dart';
import 'views/history_view.dart';

class Routes {
  static const home = '/';
  static const history = '/history';
  static const splashScreen='/splash';

  static final pages = [
    GetPage(name: home, page: () => const HomeView()),
    GetPage(name: history, page: () => const HistoryView()),
    GetPage(name: splashScreen, page: ()=> const SplashScreen()),
  ];
}
